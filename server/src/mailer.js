// Sends the sign-in code email over SMTP (any provider: Amazon SES, Brevo,
// Resend, Gmail...). Without SMTP_HOST the code is only logged, which is
// fine for local development; auth.js refuses to run that way in production.
const nodemailer = require('nodemailer');

// "Your sign-in code is {code}. It expires in {minutes} minutes. ..." in each
// app language (the app sends its language with the request).
const BODY = {
  bg: 'Вашият код за вход е {code}. Изтича след {minutes} минути. Ако не сте го поискали, пренебрегнете този имейл.',
  cs: 'Váš přihlašovací kód je {code}. Platnost vyprší za {minutes} minut. Pokud jste o něj nežádali, tento e-mail ignorujte.',
  da: 'Din login-kode er {code}. Den udløber om {minutes} minutter. Hvis du ikke har bedt om den, kan du se bort fra denne e-mail.',
  de: 'Dein Anmeldecode lautet {code}. Er läuft in {minutes} Minuten ab. Wenn du ihn nicht angefordert hast, ignoriere diese E-Mail.',
  el: 'Ο κωδικός σύνδεσής σου είναι {code}. Λήγει σε {minutes} λεπτά. Αν δεν τον ζήτησες, αγνόησε αυτό το email.',
  en: 'Your sign-in code is {code}. It expires in {minutes} minutes. If you didn’t ask for it, you can ignore this email.',
  es: 'Tu código para iniciar sesión es {code}. Caduca en {minutes} minutos. Si no lo has pedido, ignora este correo.',
  et: 'Sinu sisselogimiskood on {code}. See aegub {minutes} minuti pärast. Kui sa seda ei küsinud, eira seda kirja.',
  fi: 'Kirjautumiskoodisi on {code}. Se vanhenee {minutes} minuutissa. Jos et pyytänyt sitä, voit ohittaa tämän viestin.',
  fr: 'Votre code de connexion est {code}. Il expire dans {minutes} minutes. Si vous ne l’avez pas demandé, ignorez cet e-mail.',
  ga: 'Is é {code} do chód sínithe isteach. Rachaidh sé in éag i gceann {minutes} nóiméad. Mura ndearna tú é a iarraidh, déan neamhaird den ríomhphost seo.',
  hr: 'Vaš kôd za prijavu je {code}. Istječe za {minutes} minuta. Ako ga niste zatražili, zanemarite ovu poruku.',
  hu: 'A bejelentkezési kódod: {code}. {minutes} perc múlva lejár. Ha nem te kérted, hagyd figyelmen kívül ezt az e-mailt.',
  it: 'Il tuo codice di accesso è {code}. Scade tra {minutes} minuti. Se non l’hai richiesto, ignora questa email.',
  lt: 'Jūsų prisijungimo kodas yra {code}. Jis nustos galioti po {minutes} min. Jei jo neprašėte, nekreipkite dėmesio į šį laišką.',
  lv: 'Tavs pieteikšanās kods ir {code}. Tas zaudēs derīgumu pēc {minutes} minūtēm. Ja to nepieprasīji, ignorē šo e-pastu.',
  mt: 'Il-kodiċi tiegħek biex tidħol huwa {code}. Jiskadi f’{minutes} minuta. Jekk ma tlabtux, injora din l-email.',
  nl: 'Je inlogcode is {code}. Deze verloopt over {minutes} minuten. Heb je hem niet aangevraagd, negeer dan deze e-mail.',
  pl: 'Twój kod logowania to {code}. Wygasa za {minutes} minut. Jeśli o niego nie prosiłeś, zignoruj tę wiadomość.',
  pt: 'O seu código de início de sessão é {code}. Expira dentro de {minutes} minutos. Se não o pediu, ignore este email.',
  ro: 'Codul tău de autentificare este {code}. Expiră în {minutes} minute. Dacă nu l-ai cerut, ignoră acest e-mail.',
  sk: 'Váš prihlasovací kód je {code}. Platnosť vyprší o {minutes} minút. Ak ste oň nežiadali, tento e-mail ignorujte.',
  sl: 'Vaša koda za prijavo je {code}. Poteče čez {minutes} minut. Če je niste zahtevali, prezrite to sporočilo.',
  sv: 'Din inloggningskod är {code}. Den går ut om {minutes} minuter. Om du inte bad om den kan du ignorera det här mejlet.',
};

function createMailer(config) {
  const transport = config.smtpHost
    ? nodemailer.createTransport({
      host: config.smtpHost,
      port: config.smtpPort,
      secure: config.smtpPort === 465,
      auth: config.smtpUser ? { user: config.smtpUser, pass: config.smtpPass } : undefined,
    })
    : null;

  return {
    configured: Boolean(transport),

    async sendLoginCode({ email, code, minutes, language }) {
      const template = BODY[language] || BODY.en;
      const text = template.replace('{code}', code).replace('{minutes}', String(minutes));
      if (!transport) {
        console.log(`[mailer] SMTP not configured. Sign-in code for ${email}: ${code}`);
        return;
      }
      await transport.sendMail({
        from: config.mailFrom,
        to: email,
        // The code leads the subject, so it shows in the notification.
        subject: `${code} — Calendaria Duastella`,
        text: `${text}\n\nCalendaria Duastella · ${config.publicUrl}`,
      });
    },

    // Forwards a stored feedback report (feedback.js) to the admin. The
    // sender's email, if given, is the Reply-To.
    async sendFeedback({ to, id, type, message, email, userId, app, device, settings, createdAt }) {
      if (!transport) {
        console.log(`[mailer] SMTP not configured. Feedback #${id} (${type}) stored only.`);
        return;
      }
      const lines = [
        message,
        '',
        `Type: ${type}`,
        `Received: ${createdAt}`,
        `Reply to: ${email || '—'}`,
        `Account: ${userId || '—'}`,
        `App: ${app || '—'}`,
        `Device: ${device || '—'}`,
        `Plan settings: ${settings || '—'}`,
      ];
      await transport.sendMail({
        from: config.mailFrom,
        to,
        replyTo: email || undefined,
        subject: `[${type}] #${id} — Calendaria Duastella`,
        text: lines.join('\n'),
      });
    },
  };
}

module.exports = { createMailer };
