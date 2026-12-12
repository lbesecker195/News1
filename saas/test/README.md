# `saas/test`

Tests, run with `npm test`. The `.integration.` ones need a Postgres database.

- `helpers/`: Set-up the tests share.
- `admin.integration.test.mjs`: Staff authentication and the ad-management
  surface behind it.
- `ads.integration.test.mjs`: The ad server: who a campaign reaches, when it
  stops, and what a click is worth.
- `billing.integration.test.mjs`: The PayPal subscription lifecycle against a
  real Postgres, with PayPal stubbed at the fetch boundary.
- `corpus.integration.test.mjs`: Tests that no publisher's article text reaches
  the database.
- `editorial-writing.integration.test.mjs`: Writing the journal: discovery, the
  rewrite, the translations, and the guards that decide whether any of it gets
  published.
- `editorial.integration.test.mjs`: The imported archive: its URLs, its locales,
  and the redirects that keep every link the Hugo site published working after
  the move.
- `extract.test.mjs`: Tests reading robots.txt and extracting an article.
- `feed.integration.test.mjs`: The publish gate over real HTTP against a real
  Postgres.
- `http.test.mjs`: Tests the public pages, security headers and 404s.
- `impact.integration.test.mjs`: Reports built for one reader: which sections
  are chosen from their job, and what the page does with that.
- `mailgun-webhook.test.mjs`: Tests that forged webhooks are refused.
- `models.integration.test.mjs`: Tests the SQL against Postgres.
- `news.test.mjs`: Tests merging new stories with old ones.
- `newsletter.integration.test.mjs`: A personalised issue, assembled the way
  delivery assembles it: the day's stories, this reader's running order, and the
  advertising that pays for it.
- `openai.test.mjs`: Tests asking for JSON, and when to retry.
- `password.test.mjs`: Tests password hashing.
- `paypal.test.mjs`: Tests approval links and webhook checks.
- `pdf.test.mjs`: Tests fitting a brief to one page.
- `platform.test.mjs`: Tests cleaning up company domains and links.
- `reading.test.mjs`: Tests reading times and languages.
- `report.integration.test.mjs`: The daily report: assembled from content.json
  rather than from a template per variant, and laid out to survive being printed
  to PDF.
- `teaser.test.mjs`: Tests teasers.
- `validation.test.mjs`: Tests what each form accepts.
- `views.test.mjs`: Tests that every page renders and escapes what customers
  type.
- `worker.integration.test.mjs`: Runs the worker from end to end against
  Postgres.
- `worker.test.mjs`: Tests building each kind of message.

## See it live

- [multilingual news](https://www.rnews1.com/): the site this code ran until December 2026
- [hosted AI newsroom](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
