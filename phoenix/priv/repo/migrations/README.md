# `phoenix/priv/repo/migrations`

Ecto migrations. Each one runs the file of the same number in `../sql`, so the
Phoenix app and the Node app before it share one schema.

To change the schema, add a numbered file to `../sql` and a migration here that
runs it. Leave the ones that have already run in production as they are.

## See it live

- [daily news in 24 languages](https://www.rnews1.com/): the site this code ran until December 2026
- [daily AI stories](https://www.rnews1.com/category/ai): the same section on the site today
