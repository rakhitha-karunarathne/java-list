# java-list

**java-list** is open-source **email newsletter and mailing list software** — a self-hosted alternative to [phpList](https://www.phplist.org/). Build subscriber lists, compose and send campaigns, handle unsubscribes and bounces, and run delivery from your own SMTP and IMAP. Stack: **Java 21 / Spring Boot** backend and a **React** operator UI.

App code lives in `mailer/` (backend + SPA). Orchestration is root `compose.yaml`.

## Features

- **Mailing lists & subscribers** — Create lists, import members in bulk, search the member directory, and track per-subscriber send, bounce, and open history.
- **Email campaigns** — Compose HTML/text newsletters with attachments, queue and send to one or more lists, pause/resume/requeue, retry failures, and track unique and total opens.
- **Unsubscribe & consent** — One-click unsubscribe links and List-Unsubscribe headers; subscribers leave only the lists in that campaign.
- **Bounce handling** — Poll IMAP bounce mailboxes, correlate hard/soft bounces to recipients, disable bad addresses, and retain processed bounce history with configurable cleanup.
- **Mail-to-Send (MTS)** — Turn authorized inbound email into queued list campaigns; manage inboxes, sender grants, drop log, and domain blocks.
- **Sending paths & catalogs** — Configure SMTP paths (TLS/SSL, VERP), shared footers, and a notice path for admin alerts; test connections before you send.
- **Roles & security** — Admin, list manager, and list sender roles with list grants; JWT sign-in; optional MFA; encrypted SMTP/IMAP passwords and MFA seeds with versioned key rotation.
- **Ops & audit** — Attention inbox for failures, activity and audit logs, queue/bounce processing logs, and admin notice emails when configured.
- **Self-hosted & Docker-ready** — One `docker compose up` with MariaDB + Flyway, or run the app image against your own database.

Working V1 on Compose. Default login after empty DB install: `admin@example.com` / `changeme` (override with `MAILER_BOOTSTRAP_*`). That seeded Admin has **Receive Notification Emails** off until you opt in (dummy address).

Stack pins: **Java 21**, **Spring Boot 4.1.2**, **MariaDB 12.3.3**.

## How to run

Requires **Docker**. For host builds/tests: **JDK 21+** and **Maven 3.9+**.

### App (usual path)

```bash
git clone https://github.com/rakhitha-karunarathne/java-list.git
cd java-list
docker compose up -d --build
```

- UI / API: http://127.0.0.1:8080  
- Health: http://127.0.0.1:8080/actuator/health  

Rebuild/restart after code changes:

```bash
docker compose up -d --build --force-recreate app
```

Logs: `docker compose logs -f app`

### Optional Compose profiles

```bash
# phpMyAdmin on http://127.0.0.1:8081 only (do not publish on a public edge)
docker compose --profile tools up -d

# GreenMail SMTP 3025 / IMAP 3143 for local mail tests
docker compose --profile test up -d
```

Default shape is **app + MariaDB** only (no GreenMail).

### App-only image (your own database)

`mailer/Dockerfile` ships the app without MariaDB. Build and run against an external DB:

```bash
docker build -t ghcr.io/<owner>/java-list:latest -f mailer/Dockerfile mailer
```

Publishing a **GitHub Release** runs [`.github/workflows/publish-docker.yml`](.github/workflows/publish-docker.yml), which builds that Dockerfile and pushes `ghcr.io/<owner>/java-list` tagged with the release tag (and `latest`). First use may need the package set to public under **Packages**.

See [docs/deploy.md](docs/deploy.md#published-app-image-no-database) for required `SPRING_DATASOURCE_*` and secret env vars.

### Secrets / env (Compose)

Set via `compose.yaml` or the environment (never as UI Parameters):

| Variable | Role |
| --- | --- |
| `MAILER_SECRETS_KEY_1` … `_1024` | AES key material (≥32 bytes) per version; gaps OK; keep any version still referenced by rows |
| `MAILER_SECRETS_ACTIVE_KEY_VERSION` | Optional version used to encrypt new secrets and for migrate/rewrap; default = highest `KEY_n` present |
| `MAILER_SECRETS_MIGRATE_ON_STARTUP` | `true` → rewrap all secrets onto the active key version on boot |
| `MAILER_JWT_SECRET` | JWT signing (≥32 bytes) |
| `MAILER_OPAQUE_TOKEN_SECRET` | Unsubscribe/approve tokens (≥32 bytes) |
| `MAILER_BOOTSTRAP_EMAIL` / `MAILER_BOOTSTRAP_PASSWORD` | First Admin seed when `users` is empty |
| `MAILER_PUBLIC_BASE_URL` | Public HTTPS base for links (`https://…`) |

Key rotation (Compose/env only — no `application.yml` edit): add `MAILER_SECRETS_KEY_n` for a new version, set `MAILER_SECRETS_ACTIVE_KEY_VERSION` to that *n* (or omit to use the highest `KEY_*`), keep every older `MAILER_SECRETS_KEY_*` still referenced in the DB, set `MAILER_SECRETS_MIGRATE_ON_STARTUP=true`, recreate the app. After migrate succeeds you may drop retired env vars. Or use Parameters → **Migrate secrets**.

### Tests

```bash
cd mailer
mvn test
```

Needs Docker for Testcontainers MariaDB (and embedded GreenMail for campaign/MTS tracers).

### Host run (without rebuilding the image)

Start MariaDB (`docker compose up -d mariadb`), then from `mailer/`:

```bash
mvn spring-boot:run
```

Uses `jdbc:mariadb://localhost:3306/mailer` by default.

## Docs

- [docs/user-guide.md](docs/user-guide.md) — how to use the operator UI  
- [docs/deploy.md](docs/deploy.md) — HTTPS, secrets placement, Compose shapes, campaign E2E gate  
- [docs/db-indexes.md](docs/db-indexes.md) — hot-path Flyway indexes (bounce correlate, joins)  
- [docs/dev-environment.md](docs/dev-environment.md) — AI skills / Cursor bootstrap (not committed under `.agents/skills/`)  
- Planning / architecture / tickets under [`_bmad-output/`](_bmad-output/) (committed)

### AI skills bootstrap (new machine)

Skill trees are **not** in git. Manifest: `skills.packages.json`. Install:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\setup-dev-skills.ps1
```

```bash
./scripts/setup-dev-skills.sh
```

Then ask the IDE for `bmad setup`. Details (including AI-readable steps): [docs/dev-environment.md](docs/dev-environment.md).

## License

[MIT](LICENSE) © 2026 Rakhitha Karunarathne
