# `saas/src/models`

Postgres queries, one file per subject.

- `ad.model.mjs`: Which ads can run, and what was shown and clicked.
- `admin.model.mjs`: Staff accounts and their sessions.
- `auth.model.mjs`: Sign-in links and sessions.
- `brief.model.mjs`: Saved briefs and their PDFs.
- `company.model.mjs`: Customer settings and billing status.
- `digest.model.mjs`: Who is due a digest.
- `mailgun-event.model.mjs`: Records each Mailgun event once and applies it.
- `outbox.model.mjs`: The mail queue.
- `paypal-event.model.mjs`: Records each PayPal event once.
- `paypal-plan.model.mjs`: The PayPal plan ids the app has created.
- `story.model.mjs`: Stories, and which ones each issue picked.
- `subscriber.model.mjs`: Subscribers for each customer.
- `topic.model.mjs`: Topics to crawl, and who has claimed them.

## See it live

- [news site for your brand](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
- [business news](https://www.rnews1.com/category/business): the same section on the site today
