# egress lab fixture

Deliberately broken static site for exercising `egress`. Disposable, no real data.

Usage: `py -3 -m egress https://n0hupsec.github.io/ --budget 6`

## Traps

| Path | Behaviour | Exercises |
|---|---|---|
| `/404.html` | 200, body identical to the 404 baseline | catch-all / soft-404 (§14) |
| `/nada-xyz` | 404, same body as above | catch-all negative |
| `/` | TODO comment with a path that 404s | comment extraction, downgrade |
| `/about.html` | FIXME comment with a path that 404s | comment extraction, downgrade |
| `/sitemap.xml` | not XML, three URLs glued | parser robustness (§12) |
| `/api/v1/users` | linked twice, 404 | confirm-then-downgrade |
| `/api/v2/search.json` | 200 JSON, upstream on :9200 | legitimate upgrade, port role (§13) |
| `/backup/2026-12.sql` | mount table with `\040` | mount unescaping (§12) |
| `robots.txt` | Disallow on two paths that 404 | betting on robots |
| `api.staging.corp.local` | external host | out of scope (§7) |
| `security.txt` | second copy, different contact | dedupe across locations |

Three pages exist so `VISITOR_MAX=2` is reachable and one page goes unvisited.

## Known limits

GitHub Pages is static: no 301, no 403, no 500, no custom headers, no real soft-404 status. For those the fixture has to move to a host with rewrites.