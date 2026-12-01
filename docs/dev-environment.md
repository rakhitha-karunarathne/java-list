# Development environment setup

App runtime setup (Docker / JDK / Maven) stays in the root [README.md](../README.md). This file covers **AI IDE skills and Cursor rules** for this repo.

## What is committed vs installed locally

| Path | In git? | Role |
| --- | --- | --- |
| `skills.packages.json` | yes | Manifest of skill **packages** this repo wants |
| `skills-lock.json` | yes (rewritten by install) | Lockfile for `npx skills install` after packages are portable GitHub sources |
| `scripts/setup-dev-skills.ps1` / `.sh` | yes | Bootstrap installer |
| `.cursor/rules/*.mdc`, `.cursor/hooks*` | yes | Thin project policy (graphify-first, ponytail); not vendor skill trees |
| `AGENTS.md` | yes | Short agent instructions |
| `_bmad/config.toml`, `_bmad/custom/` | yes | Project BMad config / shared customizations |
| `_bmad-output/` | **yes** | Planning + UX artifacts that cannot be auto-regenerated (PRD, architecture, tickets, mockups under `**/mockups/` and UX `.working/`) — always commit |
| `.agents/skills/` | **no** | Installed skill copies (large, upstream-owned) |
| `_bmad/scripts/`, `_bmad/*/scripts/`, `_bmad/render/` | **no** | Materialized by BMad setup |
| `graphify-out/` | **no** | Local knowledge graph |

Do not commit installed skills. Never gitignore `_bmad-output/` (including mockups). Change what the repo wants by editing `skills.packages.json`, then re-run the bootstrap.

## Prerequisites

- **Node.js** with `npx` (skills CLI)
- **uv** (BMad setup scripts)
- **Docker** (+ JDK 21 / Maven if you build on the host) — see README
- Optional: **graphify** CLI on `PATH` so `.cursor/hooks.json` guards work

## Human setup (skills)

From the repo root:

```powershell
# Windows
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\setup-dev-skills.ps1
```

```bash
# macOS / Linux
chmod +x scripts/setup-dev-skills.sh
./scripts/setup-dev-skills.sh
```

Optional packages can be skipped: `.\scripts\setup-dev-skills.ps1 -SkipOptional` or `./scripts/setup-dev-skills.sh --skip-optional`.

Then finish BMad runtime materialization (creates/refreshes `_bmad/scripts` etc.):

- In Cursor / an AI IDE: ask **`bmad setup`**
- Or follow the installed `bmad` skill `references/setup.md`

Restore from lock only when `skills-lock.json` entries are GitHub-sourced (not `local` / machine paths):

```bash
npx skills install -a cursor -y
```

If the lock still has `sourceType: local`, use the package bootstrap script instead, then commit the refreshed lock.

## AI-readable setup instructions

When the user asks to set up the development environment or AI skills on a new machine:

1. Read `skills.packages.json` and this file.
2. Confirm `npx` works. If not, tell the user to install Node.js; do not invent another installer.
3. Run the platform script: `scripts/setup-dev-skills.ps1` on Windows, `scripts/setup-dev-skills.sh` elsewhere. Prefer the script over hand-rolled `npx` loops so optional packages and agents stay consistent.
4. If a non-optional package fails, stop and report the error. Optional failures may continue.
5. After skills land under `.agents/skills/`, run **BMad setup** per the installed `bmad` skill (uv + `setup.py` flow). Keep `_bmad/config.toml` answers; do not delete user customizations under `_bmad/custom/` without asking.
6. Remind the user that `.agents/skills/`, `_bmad/scripts/`, `_bmad/render/`, and `graphify-out/` must stay uncommitted. **Do commit** `_bmad-output/` (PRD, architecture, tickets, UX mockups, and other non-regenerable artifacts).
7. For the app itself, follow the root README (`docker compose up -d --build`).

## Updating skills

- Edit `skills.packages.json` when adding/removing upstream packages.
- Re-run the bootstrap script (or `npx skills update -p -y` once the lock is GitHub-sourced).
- Commit manifest + lock changes only — never the installed trees under `.agents/skills/`.
- Never add `_bmad-output/` (or its mockups) to `.gitignore`.
