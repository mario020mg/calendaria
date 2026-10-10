# Poner Calendaria Duastella en el VPS de IONOS

Servidor: `217.72.195.73` · Dominio: `duastella.com`

Al final tendrás la web, la API, los pagos y el inicio de sesión funcionando
en `https://duastella.com`, con HTTPS gratis y automático (Caddy + Let's
Encrypt), arranque automático tras un reinicio y copia diaria de la base de
datos.

Las órdenes que empiezan por **`PC$`** se escriben en tu ordenador (en la
carpeta del proyecto); las que empiezan por **`VPS#`**, dentro del servidor.
No copies el `PC$` ni el `VPS#`.

---

## 0. En el panel de IONOS

1. **Sistema operativo.** En el VPS, mira la imagen instalada. Esta guía es
   para **Ubuntu 24.04** (vale también Debian 12). Si es otra, reinstala el
   VPS con Ubuntu 24.04 desde el panel *antes* de seguir.
2. **Cortafuegos de IONOS** (*Red → Políticas de cortafuegos*, o
   *Servidores → tu VPS → Red*). Permite la entrada de:
   - TCP **22** (SSH)
   - TCP **80** y TCP **443** (web)
   - UDP **443** (HTTP/3, opcional)

## 1. Primer acceso y nueva contraseña

```
PC$  ssh root@217.72.195.73
```

Escribe `yes` la primera vez y la contraseña inicial del panel. Cámbiala ya:

```
VPS# passwd
```

## 2. Entrar con clave SSH (más seguro que la contraseña)

En **otra** terminal de tu PC:

```
PC$  ssh-keygen -t ed25519            # pulsa Enter a todo (o pon una frase)
PC$  ssh-copy-id root@217.72.195.73
PC$  ssh root@217.72.195.73           # ahora no debe pedir la contraseña
```

Solo si ese último paso entró **sin** pedir contraseña, desactiva el acceso
con contraseña:

```
VPS# echo "PasswordAuthentication no" > /etc/ssh/sshd_config.d/99-solo-claves.conf
VPS# systemctl restart ssh
```

> Si te quedas fuera, IONOS tiene una consola web (KVM) en el panel del VPS.

## 3. Actualizar el sistema e instalar Docker

```
VPS# apt update && apt upgrade -y
VPS# apt install -y unattended-upgrades ufw
VPS# curl -fsSL https://get.docker.com | sh
VPS# ufw allow OpenSSH
VPS# ufw allow 80,443/tcp
VPS# ufw allow 443/udp
VPS# ufw --force enable
```

`unattended-upgrades` instala solo los parches de seguridad.

## 4. Apuntar el dominio al VPS

En IONOS: *Dominios y SSL → duastella.com → DNS* (si compraste el dominio en
otro sitio, hazlo allí):

| Tipo | Nombre | Valor |
| ---- | ------ | ----- |
| A    | `@`    | `217.72.195.73` |
| A    | `www`  | `217.72.195.73` |

Borra cualquier otro registro **A** o **AAAA** de `@` y `www` que apunte a
otro sitio (por ejemplo, a una página de "parking" de IONOS). Los cambios
tardan de minutos a unas horas. Compruébalo:

```
PC$  ping -c1 duastella.com           # debe salir 217.72.195.73
```

> No contrates el SSL de IONOS: Caddy pone el certificado gratis.

## 5. Subir el proyecto

```
VPS# mkdir -p /opt/duastella
PC$  rsync -av --delete \
       --exclude .git --exclude app --exclude build --exclude branding \
       --exclude node_modules --exclude server/data --exclude server/.env \
       --exclude backups --exclude .claude-ssh \
       ./ root@217.72.195.73:/opt/duastella/
```

(Si no tienes `rsync`: `sudo apt install rsync` en tu PC.)

## 6. Configurar los secretos (`server/.env`)

```
VPS# cd /opt/duastella
VPS# cp server/.env.example server/.env
VPS# chmod 600 server/.env
VPS# nano server/.env
```

Cambia como mínimo:

```
NODE_ENV=production
PUBLIC_URL=https://duastella.com

STRIPE_SECRET_KEY=sk_live_...        # o sk_test_... para probar
STRIPE_WEBHOOK_SECRET=whsec_...      # del paso 8

SMTP_HOST=smtp-relay.brevo.com       # o el de tu proveedor de email
SMTP_PORT=587
SMTP_USER=...
SMTP_PASS=...
MAIL_FROM=Calendaria Duastella <no-reply@duastella.com>

ANTHROPIC_API_KEY=...                # para los eventos sugeridos
```

Guarda con `Ctrl+O`, `Enter`, y sal con `Ctrl+X`. **Nunca** subas este
archivo a ningún sitio ni lo pegues en un chat.

> Para que los emails no acaben en spam, tu proveedor de email te pedirá
> añadir unos registros DNS (SPF, DKIM) en el DNS de duastella.com, como en
> el paso 4.

## 7. Arrancar

```
VPS# cd /opt/duastella
VPS# docker compose -f deploy/docker-compose.yml up -d --build
VPS# docker compose -f deploy/docker-compose.yml logs -f      # Ctrl+C para salir
```

En el log de `caddy` verás que obtiene el certificado. Comprueba:

- https://duastella.com → la web
- https://duastella.com/api/health → `{"status":"ok",...}`
- https://www.duastella.com → redirige a `https://duastella.com`

Se arranca solo si el VPS se reinicia.

## 8. Conectar Stripe

En Stripe: *Desarrolladores → Webhooks → Añadir endpoint*:

- URL: `https://duastella.com/api/webhook`
- Eventos: `checkout.session.completed`,
  `checkout.session.async_payment_succeeded`,
  `customer.subscription.created`, `customer.subscription.updated`,
  `customer.subscription.deleted`

Copia el *secreto de firma* (`whsec_...`) en `STRIPE_WEBHOOK_SECRET` del
`.env` y reinicia:

```
VPS# docker compose -f deploy/docker-compose.yml up -d
```

## 9. Copias de seguridad

```
VPS# chmod +x /opt/duastella/deploy/backup.sh
VPS# /opt/duastella/deploy/backup.sh && ls /opt/duastella/backups
VPS# crontab -e
```

Añade esta línea al final (copia cada día a las 3:30, guarda 14 días):

```
30 3 * * * /opt/duastella/deploy/backup.sh >> /var/log/duastella-backup.log 2>&1
```

Una copia que solo está en el mismo servidor no sirve si el servidor se
pierde. De vez en cuando, bájatelas a tu PC:

```
PC$  rsync -av root@217.72.195.73:/opt/duastella/backups/ ./copias-duastella/
```

Mira también si IONOS ofrece *copias de seguridad / snapshots* del VPS.

**Restaurar** una copia:

```
VPS# cd /opt/duastella
VPS# gunzip -k backups/calendaria-AAAA-MM-DD.sqlite.gz
VPS# docker compose -f deploy/docker-compose.yml stop app
VPS# docker compose -f deploy/docker-compose.yml cp backups/calendaria-AAAA-MM-DD.sqlite app:/app/server/data/calendaria.sqlite
VPS# docker compose -f deploy/docker-compose.yml start app
```

## 10. Actualizar cuando cambie el código

Repite el `rsync` del paso 5 y luego:

```
VPS# cd /opt/duastella && docker compose -f deploy/docker-compose.yml up -d --build
```

Si cambiaste la web (`website/src/index.html` o `website/i18n/*.json`),
ejecuta antes en tu PC `node website/build.js`.

## 11. La app apuntando al servidor

Al compilar la versión para las tiendas:

```
PC$  cd app
PC$  flutter build appbundle --release --dart-define=CALENDARIA_SERVER_URL=https://duastella.com
PC$  flutter build ipa --release --dart-define=CALENDARIA_SERVER_URL=https://duastella.com
```

## 12. Después

- Da de alta `duastella.com` en **Google Search Console** y **Bing Webmaster
  Tools** y envía `https://duastella.com/sitemap.xml`.
- Órdenes útiles:
  - estado: `docker compose -f deploy/docker-compose.yml ps`
  - logs del servidor: `docker compose -f deploy/docker-compose.yml logs -f app`
  - reiniciar: `docker compose -f deploy/docker-compose.yml restart`
