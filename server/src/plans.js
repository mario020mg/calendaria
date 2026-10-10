// Premium plans sold through checkout. IDs, names and prices mirror
// `premiumPlans` in `app/lib/screens/premium_screen.dart` — keep them in sync.
//
// Amounts are in cents (EUR). If a `STRIPE_PRICE_<PLAN>` environment variable
// is set, that Stripe Price is used; otherwise the price is created inline
// from `amount` / `interval`, so no dashboard setup is needed to start.
const plans = {
  monthly: {
    id: 'monthly',
    name: 'Calendaria Duastella Premium — Mensual',
    amount: 499,
    currency: 'eur',
    mode: 'subscription',
    interval: 'month',
    priceEnv: 'STRIPE_PRICE_MONTHLY',
  },
  yearly: {
    id: 'yearly',
    name: 'Calendaria Duastella Premium — Anual',
    amount: 3999,
    currency: 'eur',
    mode: 'subscription',
    interval: 'year',
    priceEnv: 'STRIPE_PRICE_YEARLY',
  },
  lifetime: {
    id: 'lifetime',
    name: 'Calendaria Duastella Premium — De por vida',
    amount: 9999,
    currency: 'eur',
    mode: 'payment',
    interval: null,
    priceEnv: 'STRIPE_PRICE_LIFETIME',
  },
};

function getPlan(planId) {
  return Object.prototype.hasOwnProperty.call(plans, planId) ? plans[planId] : null;
}

// Checkout line item for [plan]: a configured Price ID, or inline price data.
function lineItemFor(plan) {
  const priceId = (process.env[plan.priceEnv] || '').trim();
  if (priceId) return { price: priceId, quantity: 1 };
  const priceData = {
    currency: plan.currency,
    unit_amount: plan.amount,
    product_data: { name: plan.name },
  };
  if (plan.interval) priceData.recurring = { interval: plan.interval };
  return { price_data: priceData, quantity: 1 };
}

// Public view of the plans (for `GET /api/plans`).
function publicPlans() {
  return Object.values(plans).map(({ id, name, amount, currency, mode, interval }) => ({
    id,
    name,
    amount,
    currency,
    recurring: mode === 'subscription',
    interval,
  }));
}

module.exports = { plans, getPlan, lineItemFor, publicPlans };
