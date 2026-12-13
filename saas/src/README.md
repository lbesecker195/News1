# `saas/src`

The Node application that the Phoenix one in `phoenix/` replaced.

- `config/`: Settings, the database pool and the PayPal connection.
- `controllers/`: Request handlers, one file per area.
- `middleware/`: Express middleware.
- `models/`: Postgres queries, one file per subject.
- `routes/`: Which URL goes to which controller.
- `services/`: Work that reaches outside the app or builds something: news,
  OpenAI, mail, PayPal and PDFs.
- `utils/`: Small pure helpers.
- `views/`: EJS templates, one folder per area.
- `workers/`: The background process, started with `npm run worker`.
- `app.mjs`: Builds the Express app.
- `server.mjs`: Starts the web process.

## See it live

- [RNews1](https://www.rnews1.com/): the site this code ran until December 2026
- [news site for your brand](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
