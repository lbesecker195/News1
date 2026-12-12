# `phoenix/deploy`

The deploy script and the web server settings it installs.

- `Caddyfile`: Caddy settings: a certificate on demand for every host the app
  serves.
- `deploy.sh`: RNews1 (Phoenix) — the one deploy script.
- `nginx-rnews1-cache.conf`: The nginx cache that can sit between Caddy and the
  app.

## See it live

- [RNews1](https://www.rnews1.com/): the site this code ran until December 2026
- [build your own news site](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
