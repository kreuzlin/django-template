# Project status

Current state of {{LIVE_URL}} and the next steps. **Every PR updates this
file** (at least "Last updated" and whatever the PR changes). Details live in
the linked docs; open work lives in GitHub issues.

_Last updated: YYYY-MM-DD (PR "…")_

## Live

- **{{LIVE_URL}}** – not live yet. _When live: since when, which host names
  redirect there._
- Deployed commit: `curl -s {{LIVE_URL}}/version`, compare with
  `git rev-parse origin/main`.
- Search engines: _`ROBOTS_TAG` value (test phase: `noindex, nofollow`)._

## Infrastructure

| What | Where |
|---|---|
| Server | UpCloud, Ubuntu 26.04, _IPv4 / IPv6_, time zone Europe/Zurich |
| Access | SSH keys only: `linard` (maintainer, `sudo`), `claude` (`ssh {{PROJECT_SLUG}}`, fixed commands); docs/deployment.md "Overview" |
| App | `/usr/local/lib/{{PROJECT_SLUG}}/` (from `server/app/`): `db` (PostgreSQL 18), `web` (GHCR image, Gunicorn), `caddy` (HTTPS) |
| Secrets | `/etc/{{PROJECT_SLUG}}/env` on the server only |
| Deploy | the site by itself within a minute after CI; the machine with `pam deploy {{PROJECT_SLUG}}` |
| Backups | 02:00 `backup.sh` (14 days in `/var/lib/{{PROJECT_SLUG}}/backups`), UpCloud backup _daily at …_; restore test `{{PROJECT_SLUG}} restore-test` |
| Cron | `/etc/cron.d/{{PROJECT_SLUG}}`, docs/deployment.md section 6 |
| Mail | _SMTP provider, sender address_ |
| DNS | _DNS provider, records pointing to the server_ |
| CI | GitHub Actions: lint + tests, `linux/amd64` image to `ghcr.io/{{GITHUB_REPO}}` (`latest`, `sha-<commit>`) on `main`; runs on `main` are queued, never cancelled |

Runbook: [`deployment.md`](deployment.md). Architecture:
[`architecture.md`](architecture.md). Decisions: [`decisions/`](decisions/).

## Done (version 1)

- _Nothing yet._

## Open issues

Overview: `gh issue list`. At the time of writing:

| # | Topic | Who |
|---|---|---|
| | | |

## Next steps

1. _…_

## Working agreements (summary)

- Conversation with the maintainer in German; docs and code in English; site
  content German (Swiss spelling). See CLAUDE.md.
- Every change via branch + PR. Claude merges every PR with
  `gh pr merge <N> --squash --auto` once the checks are green; the site goes live by
  itself, `server/` only with the maintainer's approval. Never pipe `gh` output.
- Content on the live site lives only in the production database, not in
  git; local data is a playground.
