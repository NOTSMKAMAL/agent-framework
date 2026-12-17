#!/usr/bin/env bash
# agent-framework: design-token check (D-2, M-17).
# Lists raw colors in UI code outside the theme file: hex (#abc, #aabbcc, #aabbccdd), rgb()/rgba(),
# hsl()/hsla(). Screens should use theme tokens only. Exit 1 when any are found, 0 when clean.
#
#   check-design-tokens.sh <theme-file-or-dir> <ui-path>... [--allow <path-substring>]...
#   e.g. check-design-tokens.sh theme.ts app components
#
# Tune false positives with --allow (for example a generated icon folder). Raw font sizes and spacing
# numbers are not checked here (too many false positives); the design-review skill checks those.
set -uo pipefail
[ $# -ge 2 ] || { sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
THEME="$1"; shift
PATHS=(); ALLOW=()
while [ $# -gt 0 ]; do
  if [ "$1" = "--allow" ]; then ALLOW+=("${2:-}"); shift 2; else PATHS+=("$1"); shift; fi
done
pattern='#[0-9A-Fa-f]{3}([0-9A-Fa-f]{3}([0-9A-Fa-f]{2})?)?\b|rgba?\(|hsla?\('
found=0
while IFS= read -r line; do
  file="${line%%:*}"
  case "$file" in "$THEME"|"$THEME"/*) continue ;; esac
  skip=0; for a in "${ALLOW[@]:-}"; do [ -n "$a" ] && [[ "$file" == *"$a"* ]] && skip=1; done
  [ $skip -eq 1 ] && continue
  echo "$line"; found=$((found+1))
done < <(grep -rnEI --include='*.ts' --include='*.tsx' --include='*.js' --include='*.jsx' \
          --include='*.css' --include='*.scss' --include='*.vue' --include='*.svelte' --include='*.dart' \
          --include='*.swift' --include='*.kt' --exclude-dir=node_modules --exclude-dir=.git \
          --exclude-dir=dist --exclude-dir=build "$pattern" "${PATHS[@]}" 2>/dev/null)
if [ $found -gt 0 ]; then
  echo; echo "$found raw color value(s) outside $THEME. Use theme tokens (D-2), or record a reason."; exit 1
fi
echo "No raw color values outside $THEME."
