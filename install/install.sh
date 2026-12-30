#!/usr/bin/env bash
# agent-framework installer. Works on macOS, Linux, WSL and Git Bash on Windows.
#
#   install/install.sh <project-dir> [--packs a,b,c] [--update] [--no-ci] [--dry-run]
#
# Install: copies the framework into <project>/.agents/framework, skills into .agents/skills (Codex,
# Gemini CLI, Cursor, VS Code) and .claude/skills (Claude Code), reviewer agents into .claude/agents,
# writes the managed core block at the top of AGENTS.md, makes CLAUDE.md import AGENTS.md, points
# Gemini CLI at AGENTS.md, adds usage defaults for Claude Code and Codex if the project has no settings
# file for them, adds CI workflows and a pre-commit hook, and adds secret patterns to .gitignore.
# Never touches source code. Backs up any file it replaces as <file>.bak.
# Update (--update): refreshes framework files, skills and the managed AGENTS.md block only; the
# Project section and project-edited files are left alone. Packs default to the ones installed before.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(tr -d '[:space:]' < "$SRC/VERSION")"
START='<!-- agent-framework:core:start -->'
END='<!-- agent-framework:core:end -->'

usage() { sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; exit 1; }

PROJECT=""; PACKS=""; UPDATE=0; CI=1; DRY=0
while [ $# -gt 0 ]; do
  case "$1" in
    --packs) PACKS="${2:-}"; shift 2 ;;
    --packs=*) PACKS="${1#*=}"; shift ;;
    --update) UPDATE=1; shift ;;
    --no-ci) CI=0; shift ;;
    --dry-run) DRY=1; shift ;;
    -h|--help) usage ;;
    -*) echo "Unknown option: $1" >&2; usage ;;
    *) PROJECT="$1"; shift ;;
  esac
done
[ -n "$PROJECT" ] || usage
[ -d "$PROJECT" ] || { echo "Not a directory: $PROJECT" >&2; exit 1; }
P="$(cd "$PROJECT" && pwd)"
[ "$P" != "$SRC" ] || { echo "Refusing to install the framework into itself." >&2; exit 1; }

FW="$P/.agents/framework"
if [ $UPDATE -eq 1 ] && [ -z "$PACKS" ] && [ -f "$FW/INSTALLED" ]; then
  PACKS="$(sed -n 's/^packs=//p' "$FW/INSTALLED")"
fi
IFS=',' read -r -a PACK_LIST <<< "${PACKS}"
for pk in "${PACK_LIST[@]:-}"; do
  [ -z "$pk" ] && continue
  [ -d "$SRC/packs/$pk" ] || { echo "Unknown or not-yet-written pack: $pk (see packs/README.md)" >&2; exit 1; }
done

run() { if [ $DRY -eq 1 ]; then echo "  [dry-run] $*"; else "$@"; fi; }
note() { echo "  $*"; }
backup() { # backup <file>: copies to <file>.bak (or .bak.<timestamp> if .bak exists)
  local f="$1" b="$1.bak"
  [ -e "$b" ] && b="$1.$(date +%Y%m%d%H%M%S).bak"   # keep the .bak suffix so *.bak stays ignored
  run cp "$f" "$b"; note "backed up $(basename "$f") -> $(basename "$b")"
}

echo "agent-framework v$VERSION -> $P ($([ $UPDATE -eq 1 ] && echo update || echo install))"

# 1. Framework files (fully managed: replaced on every run)
run rm -rf "$FW"
run mkdir -p "$FW/packs"
for d in core reference agents templates scripts; do run cp -R "$SRC/$d" "$FW/$d"; done
run cp "$SRC/VERSION" "$FW/VERSION"
run cp "$SRC/packs/README.md" "$FW/packs/README.md"
for pk in "${PACK_LIST[@]:-}"; do [ -n "$pk" ] && run cp -R "$SRC/packs/$pk" "$FW/packs/$pk"; done
note "framework files -> .agents/framework/"

# 2. Skills (each framework skill folder is replaced; other skills are left alone)
for dest in "$P/.agents/skills" "$P/.claude/skills"; do
  run mkdir -p "$dest"
  for s in "$SRC"/skills/*/; do
    n="$(basename "$s")"
    run rm -rf "${dest:?}/$n"
    run cp -R "$s" "$dest/$n"
  done
done
note "skills -> .agents/skills/ and .claude/skills/"
# Skills this framework used to install and has since replaced; left behind, they would give old instructions.
for old in design-explore; do
  for dest in "$P/.agents/skills" "$P/.claude/skills"; do
    if [ -d "$dest/$old" ]; then run rm -rf "${dest:?}/$old"; note "removed retired skill ${dest#"$P/"}/$old"; fi
  done
done

# 3. Reviewer agents for Claude Code (other agents read them from .agents/framework/agents/)
run mkdir -p "$P/.claude/agents"
for a in "$SRC"/agents/*.md; do run cp "$a" "$P/.claude/agents/"; done
note "reviewer agents -> .claude/agents/"

# 4. AGENTS.md: managed core block at the top, Project section below
CORE_BLOCK="$(printf '%s\n<!-- agent-framework v%s. Managed block: edit in the framework repo, not here (M-15). -->\n\n%s\n%s' \
  "$START" "$VERSION" "$(cat "$SRC/core/CORE.md")" "$END")"
A="$P/AGENTS.md"
if [ $DRY -eq 0 ]; then
  blockfile="$(mktemp)"; tmp="$(mktemp)"
  printf '%s\n' "$CORE_BLOCK" > "$blockfile"
  if [ -f "$A" ] && tr -d '\r' < "$A" | grep -qxF "$START"; then
    awk -v start="$START" -v end="$END" -v blockfile="$blockfile" '
      BEGIN { while ((getline line < blockfile) > 0) block = block line "\n" }
      { l = $0; sub(/\r$/, "", l) }
      l == start { printf "%s", block; skip = 1; next }
      l == end   { skip = 0; next }
      !skip { print }' "$A" > "$tmp"
    mv "$tmp" "$A"; note "AGENTS.md: managed block updated, Project section untouched"
  elif [ -f "$A" ]; then
    { cat "$blockfile"; echo; cat "$A"; } > "$tmp"
    backup "$A"; mv "$tmp" "$A"
    note "AGENTS.md: managed block added on top; your existing content is kept below it"
    note "  -> reshape it into the Project section (templates/PROJECT.md), or run the onboard-project skill"
  else
    { cat "$blockfile"; echo; cat "$SRC/templates/PROJECT.md"; } > "$A"
    note "AGENTS.md: created (fill in the Project section, or run the onboard-project / init-project skill)"
  fi
  rm -f "$blockfile" "$tmp"
else
  note "[dry-run] would write the managed block into AGENTS.md"
fi

# 5. CLAUDE.md imports AGENTS.md (works on every Claude Code version)
C="$P/CLAUDE.md"
if [ -f "$C" ] && tr -d '\r' < "$C" | grep -qx '@AGENTS.md'; then
  note "CLAUDE.md already imports AGENTS.md"
else
  had_claude=0
  if [ -f "$C" ]; then backup "$C"; had_claude=1; fi
  if [ $DRY -eq 0 ]; then
    printf '@AGENTS.md\n\n<!-- Claude Code reads this file; all shared rules live in AGENTS.md. Put Claude-only notes below. -->\n' > "$C"
  fi
  note "CLAUDE.md -> imports AGENTS.md"
  [ $had_claude -eq 1 ] && note "  old CLAUDE.md was backed up: move anything project-specific from it into the AGENTS.md Project section"
fi
[ -f "$P/CLAUDE.local.md" ] && note "NOTE: CLAUDE.local.md exists. Claude Code still reads it, other agents don't: move its facts into the AGENTS.md Project section."

# 6. Gemini CLI reads AGENTS.md
G="$P/.gemini/settings.json"
if [ ! -f "$G" ]; then
  run mkdir -p "$P/.gemini"
  [ $DRY -eq 0 ] && printf '{\n  "context": {\n    "fileName": ["AGENTS.md", "GEMINI.md"]\n  }\n}\n' > "$G"
  note "Gemini CLI -> .gemini/settings.json reads AGENTS.md"
elif ! grep -q 'AGENTS.md' "$G"; then
  note "ACTION: add \"context\": {\"fileName\": [\"AGENTS.md\", \"GEMINI.md\"]} to .gemini/settings.json"
fi

# 6b. Usage defaults (core/USAGE.md): written only when the file doesn't exist; never merged or replaced
usage_file() { # usage_file <template> <target> <key that shows it's already set>
  local t="$P/$2"
  if [ ! -f "$t" ]; then run mkdir -p "$(dirname "$t")"; run cp "$SRC/templates/agent-settings/$1" "$t"; note "usage defaults -> $2"
  elif ! grep -q "$3" "$t"; then note "ACTION: $2 exists; add the usage settings listed in .agents/framework/core/USAGE.md"; fi
}
usage_file claude-settings.json .claude/settings.json autoCompactWindow
usage_file codex-config.toml .codex/config.toml model_auto_compact_token_limit

# 7. CI workflows and pre-commit hook (managed files carry an 'agent-framework' header)
if [ $CI -eq 1 ]; then
  run mkdir -p "$P/.github/workflows" "$P/.githooks"
  for wf in verify security; do
    t="$P/.github/workflows/$wf.yml"
    if [ -f "$t" ] && grep -q '^# agent-framework' "$t"; then run cp "$SRC/ci/github/$wf.yml" "$t"; note "CI -> .github/workflows/$wf.yml (updated)"
    elif [ -f "$t" ]; then note "SKIPPED .github/workflows/$wf.yml (exists and isn't managed by the framework)"
    elif [ $UPDATE -eq 1 ]; then note "not adding .github/workflows/$wf.yml on update (the project removed or never had it)"
    else run cp "$SRC/ci/github/$wf.yml" "$t"; note "CI -> .github/workflows/$wf.yml"; fi
  done
  h="$P/.githooks/pre-commit"
  if [ ! -f "$h" ] || grep -q 'agent-framework' "$h"; then run cp "$SRC/ci/hooks/pre-commit" "$h"; run chmod +x "$h"; note "hook -> .githooks/pre-commit (enable: git config core.hooksPath .githooks)"
  else note "SKIPPED .githooks/pre-commit (exists and isn't managed by the framework)"; fi
fi

# 8. .gitignore secret patterns (SEC-1, SEC-3): only missing lines are appended
GI="$P/.gitignore"
missing=()
for pat in '.env' '.env.*' '!.env.example' '*.secret.local' '*.pem' '*.p8' '*.p12' '*.key' '*.bak'; do
  if [ ! -f "$GI" ] || ! tr -d '\r' < "$GI" | grep -qxF -- "$pat"; then missing+=("$pat"); fi
done
if [ ${#missing[@]} -gt 0 ]; then
  if [ $DRY -eq 0 ]; then
    { [ -f "$GI" ] && [ -n "$(tail -c1 "$GI")" ] && echo; echo "# agent-framework: secrets and backups (SEC-1, SEC-3)"; printf '%s\n' "${missing[@]}"; } >> "$GI"
  fi
  note ".gitignore: added ${missing[*]}"
fi

# 9. Record what was installed
if [ $DRY -eq 0 ]; then
  {
    echo "version=$VERSION"
    echo "packs=$(IFS=,; echo "${PACK_LIST[*]:-}")"
    echo "date=$(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo "source_commit=$(git -C "$SRC" rev-parse --short HEAD 2>/dev/null || echo unknown)"
  } > "$FW/INSTALLED"
fi

# 10. Size check: every agent reads AGENTS.md on every task, and Codex stops reading at 32 KiB by default
if [ -f "$A" ]; then
  lines=$(wc -l < "$A" | tr -d ' '); bytes=$(wc -c < "$A" | tr -d ' ')
  note "AGENTS.md is $lines lines, $bytes bytes"
  if [ "$bytes" -gt 32768 ]; then note "WARNING: over 32768 bytes; Codex will cut it off. Move Project details to docs/ and link them."
  elif [ "$lines" -gt 220 ]; then note "NOTE: over 220 lines. Move long Project notes to docs/ and link them (templates/PROJECT.md)."; fi
fi

echo
echo "Done. Next:"
echo "  1. Review the changes:  git -C \"$P\" status"
[ $UPDATE -eq 0 ] && echo "  2. Fill in the Project section of AGENTS.md (an agent can do it: skill onboard-project or init-project)."
[ $CI -eq 1 ] && echo "  3. Enable the hook once per clone:  git -C \"$P\" config core.hooksPath .githooks"
echo "  4. Commit on a branch, e.g. <you>/agent-framework-v$VERSION, and merge after CI is green."
