# `phoenix/lib/rnews1_web`

The web layer. `dispatch.ex` looks at the hostname and picks one of three
routers: the app, a customer's site, or the news archive.

- `components/`: Page layouts.
- `controllers/`: One controller per area of the site, with its templates in the
  folder of the same name.
- `plugs/`: Steps that run before a controller: who is asking, for which host,
  and how often.
- `templates/`: Documents that are not ordinary pages: feeds, sitemaps and the
  printable brief.
- `analytics.ex`: The Seriously Simple Analytics tag, on every page of every
  host.
- `archive.ex`: Builds URLs for archive articles.
- `dispatch.ex`: Three routers, one per kind of host.
- `endpoint.ex`: The HTTP endpoint: every request passes through its plugs
  before it reaches the router.
- `errors.ex`: Turns an error into a page or JSON, in the look of the host that
  asked.
- `helpers.ex`: Small things every controller does.
- `router.ex`: The routes for the app host: marketing, dashboard, API, admin and
  webhooks.
- `templates.ex`: Renders the feed, the sitemaps and the brief.
- `validation.ex`: Checks the shape of what a request sends.

## See it live

- [daily news in 24 languages](https://www.rnews1.com/): the site this code ran until December 2026
- [news site for your brand](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
- [Seriously Simple Analytics](https://seriouslysimpleanalytics.com/): the analytics tag the pages carry
