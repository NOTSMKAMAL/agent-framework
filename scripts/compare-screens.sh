#!/usr/bin/env bash
# agent-framework: screen comparison page (D-5, D-22).
# Puts the approved image and the built screenshot in one self-contained HTML page with three views:
# side by side, a slider, and a difference view (black = identical). Needs only bash and a browser.
#
#   compare-screens.sh <approved.png> <built.png> [-o <out.html>] [--title <text>]
#   e.g. compare-screens.sh docs/design/reference/home-v1.png shots/home.png -o docs/design/reviews/home-v1.html
#
# Exit 0: page written. Exit 1: page written, but the two images have different proportions, so they
# weren't captured at the same screen size; recapture before judging. Exit 2: bad arguments.
# It gives no match score on purpose: fonts and rendering always differ a little between a design tool
# and a device, and a number invites "95%, close enough". A reviewer lists the differences instead.
set -euo pipefail
usage() { sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
A=""; B=""; OUT="compare.html"; TITLE=""
while [ $# -gt 0 ]; do
  case "$1" in
    -o) [ $# -ge 2 ] || usage; OUT="$2"; shift 2 ;;
    --title) [ $# -ge 2 ] || usage; TITLE="$2"; shift 2 ;;
    -h|--help|-*) usage ;;
    *) if [ -z "$A" ]; then A="$1"; elif [ -z "$B" ]; then B="$1"; else usage; fi; shift ;;
  esac
done
[ -n "$A" ] && [ -n "$B" ] || usage
is_png() { [ "$(od -An -tx1 -N8 "$1" | tr -d ' \n')" = "89504e470d0a1a0a" ]; }
for f in "$A" "$B"; do
  [ -f "$f" ] || { echo "Not found: $f" >&2; exit 2; }
  is_png "$f" || { echo "Not a PNG: $f (export or capture as PNG)" >&2; exit 2; }
done
dims() { od -An -tu1 -j16 -N8 "$1" | tr -s ' \n' ' ' | awk '{print $1*16777216+$2*65536+$3*256+$4, $5*16777216+$6*65536+$7*256+$8}'; }
esc() { printf '%s' "$1" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g; s/"/\&quot;/g'; }
b64() { base64 < "$1" | tr -d '\r\n'; }
read -r AW AH <<< "$(dims "$A")"; read -r BW BH <<< "$(dims "$B")"
# Same proportions within 1%: 2x and 3x captures of one screen pass, different screen sizes don't.
MATCH="$(awk -v a="$AW" -v b="$AH" -v c="$BW" -v d="$BH" 'BEGIN{r=(a/b)/(c/d); print (r>0.99 && r<1.01) ? 1 : 0}')"
[ -n "$TITLE" ] || TITLE="$(basename "$B" .png)"
mkdir -p "$(dirname "$OUT")"
{
cat <<'H1'
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width">
<style>
body{margin:0;padding:24px;font:15px/1.5 system-ui,sans-serif;background:#e9eaec;color:#1b1d21}
h1{font-size:20px;margin:0 0 4px}h2{font-size:15px;margin:32px 0 8px}p{margin:0 0 8px;max-width:70ch}
.warn{background:#fff1d6;border:1px solid #c98a12;padding:8px 12px;border-radius:6px}
.row{display:flex;gap:24px;flex-wrap:wrap}figure{margin:0}figcaption{margin-bottom:6px;font-weight:600}
img{display:block;width:390px;max-width:100%;height:auto}
.stack{position:relative;width:390px;max-width:100%}.stack img+img{position:absolute;inset:0;height:100%}
.diff{isolation:isolate}.diff img+img{mix-blend-mode:difference}
input{width:390px;max-width:100%;margin:8px 0}
</style>
H1
printf '<title>Compare: %s</title></head><body>\n<h1>%s</h1>\n' "$(esc "$TITLE")" "$(esc "$TITLE")"
printf '<p>Approved: %s (%s×%s). Built: %s (%s×%s).</p>\n' "$(esc "$A")" "$AW" "$AH" "$(esc "$B")" "$BW" "$BH"
[ "$MATCH" = 1 ] || printf '<p class="warn"><strong>Different proportions.</strong> These were not captured at the same screen size. Recapture before judging; the slider and difference views below are stretched.</p>\n'
printf '<h2>Side by side</h2><div class="row"><figure><figcaption>Approved</figcaption><img id="a" alt="Approved design" src="data:image/png;base64,'; b64 "$A"
printf '"></figure><figure><figcaption>Built</figcaption><img id="b" alt="Built screen" src="data:image/png;base64,'; b64 "$B"
cat <<'H2'
"></figure></div>
<h2>Slider</h2><label for="s">Left of the line: approved. Right: built.</label><br><input id="s" type="range" min="0" max="100" value="50">
<div class="stack" id="slide"></div>
<h2>Difference</h2><p>Black is identical. Thin outlines around text are normal font rendering; solid shapes are real differences.</p>
<div class="stack diff" id="diff"></div>
<script>
const a=document.getElementById('a'),b=document.getElementById('b'),s=document.getElementById('s');
const copy=(n,box)=>{const i=n.cloneNode();i.removeAttribute('id');document.getElementById(box).append(i);return i};
copy(b,'slide');const top_=copy(a,'slide');copy(a,'diff');copy(b,'diff');
const set=()=>{top_.style.clipPath=`inset(0 ${100-s.value}% 0 0)`};s.addEventListener('input',set);set();
</script></body></html>
H2
} > "$OUT"
echo "Wrote $OUT"
if [ "$MATCH" != 1 ]; then
  echo "Different proportions: approved ${AW}x${AH}, built ${BW}x${BH}. Recapture at the same screen size (D-22)." >&2; exit 1
fi
