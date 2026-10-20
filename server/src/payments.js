// Payment routes: Stripe Checkout for the Premium plans, the Stripe webhook
// that records each user's subscription, and the subscription-status lookup.
const express = require('express');
const { getPlan, lineItemFor, publicPlans } = require('./plans');
const { normalizeEmail } = require('./auth');

// Account IDs (and, from before accounts, install IDs): 1–128 safe characters.
const USER_ID_PATTERN = /^[A-Za-z0-9._:-]{1,128}$/;

// Express 4 does not forward rejected promises to the error handler.
const asyncRoute = (fn) => (req, res, next) => Promise.resolve(fn(req, res, next)).catch(next);

const idOf = (value) => (typeof value === 'string' ? value : value && value.id) || null;

// `current_period_end` moved from the subscription to its items in newer
// Stripe API versions; accept either.
function periodEndOf(subscription) {
  if (subscription.current_period_end) return subscription.current_period_end;
  const item = subscription.items && subscription.items.data && subscription.items.data[0];
  return (item && item.current_period_end) || null;
}

function planIdOf(subscription) {
  const fromMetadata = subscription.metadata && subscription.metadata.planId;
  if (getPlan(fromMetadata)) return fromMetadata;
  const item = subscription.items && subscription.items.data && subscription.items.data[0];
  const interval = item && item.price && item.price.recurring && item.price.recurring.interval;
  return interval === 'year' ? 'yearly' : 'monthly';
}

function createPayments({ config, db, stripe, auth }) {
  const notConfigured = (res) =>
    res.status(503).json({ error: 'Payments are not configured on this server' });

  function saveFromSubscription(subscription, userId) {
    if (!userId) {
      console.warn(`[payments] No user for subscription ${subscription.id}; ignored`);
      return;
    }
    db.saveSubscription({
      userId,
      planId: planIdOf(subscription),
      status: subscription.status,
      stripeCustomerId: idOf(subscription.customer),
      stripeSubscriptionId: subscription.id,
      currentPeriodEnd: periodEndOf(subscription),
    });
  }

  async function handleCheckoutCompleted(session) {
    const metadata = session.metadata || {};
    const userId = session.client_reference_id || metadata.userId;
    if (!userId) {
      console.warn(`[payments] Checkout session ${session.id} has no user; ignored`);
      return;
    }
    const customerId = idOf(session.customer);
    if (customerId) {
      const email = (session.customer_details && session.customer_details.email) || null;
      db.saveCustomer({ userId, stripeCustomerId: customerId, email });
    }

    if (session.mode === 'payment') {
      // Lifetime: one-off payment. No longer sold, but a checkout opened
      // before that can still complete here; async methods (e.g. SEPA)
      // complete later via `checkout.session.async_payment_succeeded`.
      if (session.payment_status !== 'paid') return;
      db.saveSubscription({
        userId,
        planId: getPlan(metadata.planId) ? metadata.planId : 'lifetime',
        status: 'active',
        stripeCustomerId: customerId,
      });
    } else if (session.mode === 'subscription' && session.subscription) {
      const subscription = typeof session.subscription === 'string'
        ? await stripe.subscriptions.retrieve(session.subscription)
        : session.subscription;
      saveFromSubscription(subscription, userId);
    }
  }

  async function handleEvent(event) {
    const object = event.data.object;
    switch (event.type) {
      case 'checkout.session.completed':
      case 'checkout.session.async_payment_succeeded':
        await handleCheckoutCompleted(object);
        break;
      case 'customer.subscription.created':
      case 'customer.subscription.updated':
      case 'customer.subscription.deleted': {
        const userId = (object.metadata && object.metadata.userId)
          || db.findUserIdBySubscriptionId(object.id);
        saveFromSubscription(object, userId);
        break;
      }
      default:
        break;
    }
  }

  // Mounted with `express.raw()`: signature checks need the exact raw body.
  const webhook = asyncRoute(async (req, res) => {
    if (!stripe || !config.stripeWebhookSecret) return notConfigured(res);
    let event;
    try {
      event = stripe.webhooks.constructEvent(
        req.body,
        req.headers['stripe-signature'],
        config.stripeWebhookSecret
      );
    } catch (err) {
      return res.status(400).json({ error: `Webhook signature verification failed: ${err.message}` });
    }
    await handleEvent(event);
    res.json({ received: true });
  });

  const router = express.Router();

  router.get('/plans', (req, res) => {
    res.json({ plans: publicPlans() });
  });

  // Premium belongs to an account: the signed-in one (the app sends its
  // Bearer token), or, from the website, the account of the email typed in,
  // created if needed. Signing in to the app with that email then unlocks it.
  router.post('/checkout', asyncRoute(async (req, res) => {
    const { planId, email } = req.body || {};
    const plan = getPlan(planId);
    if (!plan) {
      return res.status(400).json({ error: 'Unknown planId (expected monthly or yearly)' });
    }
    let account = auth.accountOf(req);
    if (!account) {
      const normalized = normalizeEmail(email);
      if (!normalized) {
        return res.status(401).json({ error: 'Sign in or give the email of your account' });
      }
      account = db.findOrCreateAccount(normalized);
    }
    if (!stripe) return notConfigured(res);
    const userId = account.id;

    const metadata = { userId, planId: plan.id };
    const params = {
      mode: plan.mode,
      line_items: [lineItemFor(plan)],
      client_reference_id: userId,
      metadata,
      allow_promotion_codes: true,
      success_url: `${config.publicUrl}/success?session_id={CHECKOUT_SESSION_ID}`,
      cancel_url: `${config.publicUrl}/cancel`,
    };
    const customer = db.getCustomer(userId);
    if (customer) {
      params.customer = customer.stripe_customer_id;
    } else {
      params.customer_email = account.email;
    }
    if (plan.mode === 'subscription') {
      params.subscription_data = { metadata };
    } else {
      params.payment_intent_data = { metadata };
      if (!customer) params.customer_creation = 'always';
    }

    const session = await stripe.checkout.sessions.create(params);
    // `userId` lets the website's success page poll the status.
    res.status(201).json({ id: session.id, url: session.url, userId });
  }));

  router.get('/subscription/:userId', (req, res) => {
    const { userId } = req.params;
    if (!USER_ID_PATTERN.test(userId)) {
      return res.status(400).json({ error: 'Invalid userId' });
    }
    res.json(db.getSubscriptionStatus(userId));
  });

  return { webhook, router };
}

module.exports = { createPayments };
