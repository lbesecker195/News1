# `saas/migrations`

The database schema, one step per file. `npm run migrate` applies each file
once, in name order.

- `001_initial.sql`: Rnews1 initial schema.
- `002_newsletters_and_ads.sql`: Personalised newsletters and the advertising
  that pays for them.
- `003_admin.sql`: Platform staff: the people who run the ad server.
- `004_story_dedupe_scope.sql`: Scope story de-duplication to the topic rather
  than the platform.
- `005_source_extraction.sql`: Provenance for stories written from the article
  rather than the headline.
- `006_editorial_content.sql`: Editorial articles, imported from the Hugo site,
  in twelve languages.
- `007_brief_report.sql`: The daily report page.
- `008_custom_reports.sql`: Reports built for one person rather than one
  company.

## See it live

- [AI-written news site](https://www.rnews1.com/): the site this code ran until December 2026
- [hosted AI newsroom](https://app.rnews1.com/): today's product, a news site that writes itself on your domain
