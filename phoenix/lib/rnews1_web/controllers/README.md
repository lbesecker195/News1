# `phoenix/lib/rnews1_web/controllers`

One controller per area of the site, with its templates in the folder of the
same name.

- `admin_html/`: Templates for the staff pages.
- `archive_html/`: Templates for the news archive and its newsletter.
- `auth_html/`: The template for signing in by emailed link.
- `feed_html/`: Templates for a customer's published stories and the embed.
- `site_html/`: Templates for the marketing pages and the dashboard.
- `subscriber_html/`: Templates for confirming and ending a subscription.
- `tenant_site_html/`: Templates for a customer's own news site.
- `admin_controller.ex`: Staff sign-in, and managing advertisers and campaigns.
- `archive_controller.ex`: The news archive: listings, articles and languages.
- `auth_controller.ex`: Sign-in by emailed link or password.
- `company_controller.ex`: The customer's settings and preview.
- `error_html.ex`: Error pages, in the look of the host that asked.
- `feed_controller.ex`: A customer's stories as a page, RSS, an embed, a brief
  and a PDF.
- `newsletter_controller.ex`: A news site's newsletter list, for the account
  that owns it.
- `site_controller.ex`: The home page, dashboard, legal pages, health check,
  robots.txt and sitemap.
- `small_controllers.ex`: Billing, domains, click events, webhooks and ad links.
- `subscriber_controller.ex`: Adding, confirming and removing subscribers.
- `tenant_site_controller.ex`: A customer's own site.

## See it live

- [RNews1](https://www.rnews1.com/): the site this code ran until December 2026
- [health news](https://www.rnews1.com/category/health): the same section on the site today
- [build your own news site](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
