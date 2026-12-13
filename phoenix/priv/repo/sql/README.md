# `phoenix/priv/repo/sql`

The schema, as plain SQL. The files in `../migrations` run these in order.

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
- `009_custom_domains.sql`: Customer sites.
- `010_click_events.sql`: What gets clicked.
- `011_plans.sql`: Plans. standard $25/month.
- `012_tenant_passwords.sql`: Passwords for customer accounts.
- `013_publications.sql`: Publications: the editorial sites we run.
- `014_publication_branding.sql`: A publication's own line, shown beside its
  name and used as the meta description.
- `015_translation_key_per_publication.sql`: A translation group belongs to a
  publication, like the slug it is derived from. 013 made a slug unique per
  publication so two sites could each run a "spring-collections-2027", but left
  this index global.
- `016_publication_owners.sql`: Who owns a publication.
- `017_archive_masthead.sql`: The archive's newsletter masthead reads its
  publication row, as every other publication's does — the same template for all
  of them.
- `018_newsletter.sql`: The newsletter: who asked for which publication's daily
  edition, and which editions have gone out.

## See it live

- [AI-written news site](https://www.rnews1.com/): the site this code ran until December 2026
- [artificial intelligence news](https://www.rnews1.com/category/ai): the same section on the site today
