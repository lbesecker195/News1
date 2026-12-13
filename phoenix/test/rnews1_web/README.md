# `phoenix/test/rnews1_web`

Tests that make requests to each kind of host.

- `accounts_test.exs`: Tests sign-in by link and by password.
- `analytics_test.exs`: Tests which pages carry the analytics tag, and under
  what name.
- `app_newsletter_test.exs`: A news site's newsletter list, seen from the
  account that owns the site.
- `archive_test.exs`: Tests archive URLs, languages and redirects.
- `briefs_test.exs`: Tests the brief page and its settings.
- `misc_test.exs`: Tests clicks, ads, admin, webhooks and the mail queue.
- `newsletter_test.exs`: The newsletter on each publication's own site: the
  sign-up form, and the web version every emailed copy links to.
- `positioning_test.exs`: Tests that the site's own pages and emails describe
  the product.
- `sites_test.exs`: Tests customer sites: subdomains, custom domains and plans.

## See it live

- [daily news in 24 languages](https://www.rnews1.com/): the site this code ran until December 2026
- [automated industry newsletter](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
