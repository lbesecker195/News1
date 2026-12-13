# `saas/src/config`

Settings, the database pool and the PayPal connection.

- `content.mjs`: Reads the copy and layout from `content.json`.
- `database.mjs`: The Postgres pool.
- `env.mjs`: Reads and checks the environment.
- `paypal.mjs`: Talks to PayPal, and keeps its access token.

## See it live

- [daily news in 24 languages](https://www.rnews1.com/): the site this code ran until December 2026
- [build your own news site](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
