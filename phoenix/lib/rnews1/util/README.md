# `phoenix/lib/rnews1/util`

Small pure helpers, with no database behind them.

- `hosts.ex`: Hostnames: which kind of site a request is for, and which names a
  customer may use.
- `html.ex`: Escaping, and the check every outside link goes through.
- `http_error.ex`: An error with an HTTP status: rendered as the message page or
  as JSON.
- `ids.ex`: Checks and makes ids, sign-in tokens and their hashes.
- `languages.ex`: The twelve languages the archive publishes in.
- `markdown.ex`: A small renderer for the app's own Markdown.
- `overlap.ex`: How much verbatim text two passages share.
- `password.ex`: Password hashing, with Argon2id.
- `plans.ex`: What a plan buys.
- `reading_time.ex`: Minutes to read a body of text.
- `slug.ex`: URL slugs and subdomain labels from human text.
- `teaser.ex`: The one-line teaser under a headline.

## See it live

- [noticias en español](https://www.rnews1.com/es): the same news, in another language
- [actualités en français](https://www.rnews1.com/fr): the same news, in another language
