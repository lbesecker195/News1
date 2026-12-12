# `phoenix/lib/rnews1_web/plugs`

Steps that run before a controller: who is asking, for which host, and how
often.

- `auth.ex`: Reads the customer's session and the staff session.
- `host.ex`: Works out whose site a request is for.
- `origin.ex`: Refuses forms posted from other sites.
- `rate_limit.ex`: Limits how often one caller can ask.
- `remote_ip.ex`: The client's address behind a known number of proxies.
- `secure_headers.ex`: Security headers, including a strict content security
  policy.

## See it live

- [daily news in 24 languages](https://www.rnews1.com/): the site this code ran until December 2026
- [one-tag website analytics](https://seriouslysimpleanalytics.com/): the analytics tag the pages carry
