# `phoenix/lib/rnews1`

The domain: tenants, stories, newsletters, ads and the mail queue. The database
work is hand-written SQL.

- `services/`: Work that reaches outside the app or builds something: finding
  and writing stories, mail, PayPal, DNS checks and PDFs.
- `util/`: Small pure helpers, with no database behind them.
- `workers/`: The background loops that keep topics fresh, schedule digests and
  deliver mail.
- `accounts.ex`: Tenants and how they sign in: by emailed link, or by an
  optional password.
- `admins.ex`: Platform staff: a separate table, a separate cookie, a password.
- `ads.ex`: Ad selection and delivery accounting; targeting is matched in SQL.
- `application.ex`: Starts the app and the processes it keeps running.
- `briefs.ex`: The day's brief: one per tenant per day, plus custom reports.
- `cache.ex`: A public ETS table for small TTL caches: robots.txt, the PayPal
  token.
- `cli.ex`: The operations the Node app offered as npm scripts.
- `clicks.ex`: Click events: what gets clicked, never who clicked it.
- `companies.ex`: Tenant settings, the published-feed lookup, and billing state
  changes.
- `contacts.ex`: Whose list an address is on, and so who may mail it.
- `content.ex`: Copy and layout from content.json: the brand, the archive's
  copy, and the briefing page's blocks.
- `db.ex`: Runs the hand-written SQL.
- `digests.ex`: Finds the next customer due a digest today, and holds it while
  the digest is built.
- `editions.ex`: Assembles a publication's daily newsletter edition.
- `env.ex`: Settings while the app runs, under the same names the Node app used.
- `http.ex`: Every outbound request goes through here, so tests can stand in for
  the network.
- `import.ex`: Bringing content in: the Hugo tree, and the CSV export the Node
  deploy made.
- `newsletter.ex`: Who receives a publication's daily edition.
- `outbox.ex`: The mail queue: claimed with SKIP LOCKED, moved through a small
  status machine.
- `paypal_events.ex`: Records each PayPal event once, so a repeated webhook does
  nothing.
- `postgrex_types.ex`: UUIDs as strings on the wire.
- `publications.ex`: The editorial sites we publish.
- `release.ex`: Tasks a release can run without Mix, such as migrations.
- `repo.ex`: The Ecto repository, the way into Postgres.
- `sites.ex`: Tenant sites: the brandable subdomain and the customer's own
  hostname.
- `sql_split.ex`: Splits a SQL file into statements.
- `stories.ex`: Stories we have written: the newsletter's crawl stories, the
  imported Hugo archive, and the articles the writer publishes now.
- `subscribers.ex`: The newsletter list.
- `topics.ex`: Crawl topics, leased rather than locked.

## See it live

- [hosted AI newsroom](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
- [technology news](https://www.rnews1.com/category/technology): the same section on the site today
