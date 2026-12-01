#!/usr/bin/env bash
# Install project AI skills from skills.packages.json into .agents/skills/ (gitignored).
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$REPO_ROOT/skills.packages.json"
SKIP_OPTIONAL=0
if [[ "${1:-}" == "--skip-optional" ]]; then
  SKIP_OPTIONAL=1
fi

if [[ ! -f "$MANIFEST" ]]; then
  echo "Missing manifest: $MANIFEST" >&2
  exit 1
fi

if ! command -v npx >/dev/null 2>&1; then
  echo "Required command not found: npx" >&2
  exit 1
fi

PYTHON=python3
if ! command -v python3 >/dev/null 2>&1; then
  PYTHON=python
fi
if ! command -v "$PYTHON" >/dev/null 2>&1; then
  echo "Required command not found: python3" >&2
  exit 1
fi

cd "$REPO_ROOT"

INSTALL_LIST="$("$PYTHON" - <<'PY' "$MANIFEST"
import json, sys
m = json.load(open(sys.argv[1], encoding="utf-8"))
agents = " ".join(m.get("agents") or ["cursor"])
print("AGENTS\t" + agents)
for p in m.get("packages") or []:
    skills = ",".join(p.get("skills") or [])
    print("\t".join([
        "PKG",
        p["source"],
        "1" if p.get("fullDepth") else "0",
        "1" if p.get("optional") else "0",
        skills,
    ]))
for step in m.get("postInstall") or []:
    print("POST\t" + step)
PY
)"

AGENTS="cursor"
while IFS= read -r line; do
  kind=${line%%$'\t'*}
  rest=${line#*$'\t'}
  case "$kind" in
    AGENTS)
      AGENTS="$rest"
      ;;
    PKG)
      IFS=$'\t' read -r SOURCE FULLDEPTH OPTIONAL SKILLS <<< "$rest"
      if [[ "$OPTIONAL" == "1" && "$SKIP_OPTIONAL" == "1" ]]; then
        echo "SKIP optional $SOURCE"
        continue
      fi
      set -- npx skills add "$SOURCE" -y
      # shellcheck disable=SC2086
      for a in $AGENTS; do
        set -- "$@" -a "$a"
      done
      if [[ "$FULLDEPTH" == "1" ]]; then
        set -- "$@" --full-depth
      fi
      if [[ -n "$SKILLS" ]]; then
        OLDIFS=$IFS
        IFS=','
        # shellcheck disable=SC2086
        for s in $SKILLS; do
          set -- "$@" --skill "$s"
        done
        IFS=$OLDIFS
      else
        set -- "$@" --skill '*'
      fi
      echo "INSTALL $SOURCE"
      if ! "$@"; then
        if [[ "$OPTIONAL" == "1" ]]; then
          echo "WARN: optional package failed ($SOURCE); continuing." >&2
          continue
        fi
        echo "npx skills add failed for $SOURCE" >&2
        exit 1
      fi
      ;;
    POST)
      : # collected below via second pass
      ;;
  esac
done <<< "$INSTALL_LIST"

echo
echo "Skills install finished. Next:"
while IFS= read -r line; do
  kind=${line%%$'\t'*}
  rest=${line#*$'\t'}
  if [[ "$kind" == "POST" ]]; then
    echo " - $rest"
  fi
done <<< "$INSTALL_LIST"
echo "Or ask your AI IDE: read docs/dev-environment.md and finish BMad setup."
