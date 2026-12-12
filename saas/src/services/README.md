# `saas/src/services`

Work that reaches outside the app or builds something: news, OpenAI, mail,
PayPal and PDFs.

- `ad.service.mjs`: Chooses the ads for an issue.
- `billing.service.mjs`: Checkout, cancelling, and what each PayPal event means.
- `brief-page.service.mjs`: Renders a brief as a web page.
- `brief.service.mjs`: Renders an issue as an email.
- `campaign.service.mjs`: Stops a campaign when its numbers turn bad.
- `editorial.service.mjs`: Writes and translates the journal.
- `extract.service.mjs`: Fetches the article behind a headline, if robots.txt
  allows it.
- `impact.service.mjs`: Chooses the sections that matter to one reader's job.
- `mailer.service.mjs`: Sends mail through Mailgun.
- `mailgun-webhook.service.mjs`: Checks a Mailgun webhook's signature and reads
  it.
- `news.service.mjs`: Finds news for a topic.
- `openai.service.mjs`: Asks OpenAI for JSON, with retries.
- `paypal.service.mjs`: Plans and subscriptions at PayPal.
- `pdf.service.mjs`: Prints a brief to one PDF page.
- `platform.service.mjs`: Cleans up company domains.
- `report.service.mjs`: Builds a report for one reader.
- `story.service.mjs`: Puts an issue together from the day's stories.

## See it live

- [AI news today](https://www.rnews1.com/category/ai): the same section on the site today
- [free SMTP relay](https://ai.agentemaillist.com/): the service that can carry the newsletter
