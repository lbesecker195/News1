# `phoenix/lib/rnews1/services`

Work that reaches outside the app or builds something: finding and writing
stories, mail, PayPal, DNS checks and PDFs.

- `ai.ex`: Chat Completions with a forced JSON object response; retries only
  transient errors.
- `brief_page.ex`: The brief as a landing page.
- `campaigns.ex`: Stops an outbound campaign when its own numbers turn bad.
- `domains.ex`: Checks, by DNS record, that a customer controls the hostname
  they want served.
- `edition_mail.ex`: One edition of a publication's newsletter, as an email.
- `editorial.ex`: Writes the journal: one article per section, in every
  language, never the same story twice.
- `extract.ex`: Fetches the article behind a headline. It obeys robots.txt and
  never stores the publisher's text.
- `impact.ex`: Which parts of the news bear on one person's working life.
- `issue_mail.ex`: The newsletter, rendered once per reader.
- `mailer.ex`: Sending through Mailgun; an unknown outcome is never retried.
- `news.ex`: Finds the day's candidate stories.
- `paypal.ex`: The PayPal REST client and the subscription operations on top of
  it.
- `pdf.ex`: The brief page, rendered to PDF by a real Chrome through ChromicPDF.
- `pdf_starter.ex`: Starts ChromicPDF next to the application supervisor instead
  of under it.
- `story_pipeline.ex`: The daily run: three articles a topic, read and then
  written up afresh.
- `suppressions.ex`: Copies the email provider's suppression lists in, so no
  mail is queued that it would refuse.

## See it live

- [artificial intelligence news](https://www.rnews1.com/category/ai): the same section on the site today
- [business news](https://www.rnews1.com/category/business): the same section on the site today
- [Agent Email List](https://ai.agentemaillist.com/): the service that can carry the newsletter
