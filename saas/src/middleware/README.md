# `saas/src/middleware`

Express middleware.

- `admin.middleware.mjs`: Requires a staff session.
- `auth.middleware.mjs`: Finds the customer behind a session, and requires one.
- `error.middleware.mjs`: The 404 and error pages, as HTML or JSON.
- `origin.middleware.mjs`: Refuses changes sent from other sites.
- `rate-limit.middleware.mjs`: Request limits for each area.

## See it live

- [multilingual news](https://www.rnews1.com/): the site this code ran until December 2026
- [hosted AI newsroom](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
