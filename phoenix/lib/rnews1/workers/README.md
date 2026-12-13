# `phoenix/lib/rnews1/workers`

The background loops that keep topics fresh, schedule digests and deliver mail.

- `loop.ex`: One background loop: a step, an interval, and whether to drain.
- `worker.ex`: The work the loops do, as plain functions.

## See it live

- [RNews1](https://www.rnews1.com/): the site this code ran until December 2026
- [international news](https://www.rnews1.com/category/international): the same section on the site today
