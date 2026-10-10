// Entry point: `npm start`.
const config = require('./config');
const { createApp } = require('./app');

const app = createApp(config);

app.listen(config.port, () => {
  console.log(`[server] Calendaria Duastella listening on http://localhost:${config.port}`);
  console.log(`[server] Serving website from ${config.websiteDir}`);
});
