#!/bin/sh
# Daily copy of the SQLite database (accounts, subscriptions, customers).
# Uses SQLite's online backup, so it is safe while the server runs. Keeps
# the last 14 copies in /opt/duastella/backups. Run by cron (see GUIA.md);
# copy that folder off the server from time to time too.
set -eu

DIR=/opt/duastella
DEST="$DIR/backups"
STAMP=$(date +%Y-%m-%d)
mkdir -p "$DEST"

cd "$DIR"
docker compose -f deploy/docker-compose.yml exec -T app node -e "
  const Database = require('better-sqlite3');
  new Database('data/calendaria.sqlite', { readonly: true })
    .backup('data/backup.sqlite')
    .then(() => console.log('ok'))
    .catch((e) => { console.error(e); process.exit(1); });
"
docker compose -f deploy/docker-compose.yml cp app:/app/server/data/backup.sqlite "$DEST/calendaria-$STAMP.sqlite"
gzip -f "$DEST/calendaria-$STAMP.sqlite"

# Keep the newest 14.
ls -1t "$DEST"/calendaria-*.sqlite.gz | tail -n +15 | xargs -r rm --
