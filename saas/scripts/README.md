# `saas/scripts`

Command-line tools. Each has an `npm run` command in `package.json`.

- `create-admin.mjs`: Creates or updates a staff account.
- `create-content.mjs`: Writes the journal: one article per section, in every
  language.
- `custom-report.mjs`: Builds a report for one reader from their job.
- `import-contacts.mjs`: Imports a contact export.
- `import-hugo.mjs`: Brings the Hugo site's articles into Postgres.
- `login-link.mjs`: Prints the sign-in link that would have been emailed.
- `migrate.mjs`: Applies the SQL files in `migrations/`.
- `render-pdf.mjs`: Prints a brief to PDF.
- `translate.mjs`: Fills in missing translations.

## See it live

- [multilingual news](https://www.rnews1.com/): the site this code ran until December 2026
- [noticias en español](https://www.rnews1.com/es): the same news, in another language
