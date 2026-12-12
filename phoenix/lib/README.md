# `phoenix/lib`

The application code: `rnews1` is the news and the customers, `rnews1_web` is
everything that speaks HTTP.

- `mix/`: Mix tasks this app adds.
- `rnews1/`: The domain: tenants, stories, newsletters, ads and the mail queue.
- `rnews1_web/`: The web layer.
- `rnews1.ex`: Documents the namespace the domain lives in.
- `rnews1_web.ex`: Shared set-up for controllers, components and routers.

## See it live

- [daily news in 24 languages](https://www.rnews1.com/): the site this code ran until December 2026
- [automated industry newsletter](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
