# `phoenix/test/rnews1`

Tests for the domain, the services and the helpers.

- `editions_test.exs`: The newsletter edition: one template, every publication,
  one day at a time.
- `newsletter_test.exs`: Who gets each publication's daily edition, and how it
  is scheduled and built.
- `pipeline_test.exs`: Runs the content pipeline and delivery from end to end,
  with the network stubbed.
- `release_test.exs`: Tests taking over a database the Node app built.
- `services_test.exs`: Tests article extraction, domain checks, the Mailgun
  webhook, the newsletter and the PDF.
- `suppressions_test.exs`: The provider's bounce, complaint and unsubscribe
  lists, brought into contacts so RNews1 stops queueing mail the provider will
  refuse.
- `util_test.exs`: Tests the helpers.

## See it live

- [science news](https://www.rnews1.com/category/science): the same section on the site today
- [build your own news site](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
