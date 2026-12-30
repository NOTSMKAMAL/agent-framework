#!/usr/bin/env bash
# agent-framework: screen comparison page (D-5, D-22).
# Puts the approved image and the built screenshot in one self-contained HTML page with three views:
# side by side, a slider, and a difference view (black = identical). Needs only bash and a browser.
#
#   compare-screens.sh <approved.png> <built.png> [--page] [-o <out.html>] [--title <text>]
#   e.g. compare-screens.sh docs/design/reference/home-v1.png shots/home.png -o docs/design/reviews/home-v1.html
#
# --page: for a web page that scrolls. Compares by width, lines both up from the top, never stretches them,
#         and reports how much taller or shorter the built page is. Without it, both are one phone screen.
#
# Exit 0: page written. Exit 1: page written, but the two images weren't captured at the same screen size;
# recapture before judging. Exit 2: bad arguments.
# It gives no match score on purpose: fonts and rendering always differ a little between a design tool
# and a device, and a number invites "95%, close enough". A reviewer lists the differences instead.
set -euo pipefail
usage() { sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
A=""; B=""; OUT="compare.html"; TITLE=""; PAGE=0
while [ $# -gt 0 ]; do
  case "$1" in
    -o) [ $# -ge 2 ] || usage; OUT="$2"; shift 2 ;;
    --title) [ $# -ge 2 ] || usage; TITLE="$2"; shift 2 ;;
    --page) PAGE=1; shift ;;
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
if [ $PAGE -eq 1 ]; then
  # Same width, allowing 1x, 2x and 3x captures of it. Heights may differ: that is a finding, not a mistake.
  MATCH="$(awk -v a="$AW" -v c="$BW" 'BEGIN{r=(a>c)?a/c:c/a; ok=0; for(k=1;k<=3;k++) if(r>k*0.995 && r<k*1.005) ok=1; print ok}')"
  W=$(( AW < BW ? AW : BW ))
  HNOTE="$(awk -v w="$W" -v a="$AW" -v b="$AH" -v c="$BW" -v d="$BH" 'BEGIN{x=int(b*w/a+.5); y=int(d*w/c+.5); if(x==y) print "Both are " x " px tall."; else print "At " w " px wide, the approved page is " x " px tall and the built page is " y " px tall."}')"
  WHY="widths"
else
  # Same proportions within 1%: 2x and 3x captures of one screen pass, different screen sizes don't.
  MATCH="$(awk -v a="$AW" -v b="$AH" -v c="$BW" -v d="$BH" 'BEGIN{r=(a/b)/(c/d); print (r>0.99 && r<1.01) ? 1 : 0}')"
  W="$(awk -v a="$AW" -v b="$AH" 'BEGIN{print (a<b) ? 390 : 1200}')"
  HNOTE=""; WHY="proportions"
fi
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
figure{flex:0 1 var(--w);min-width:0}img{display:block;width:100%;height:auto}.row{flex-wrap:nowrap}
.stack{position:relative;width:var(--w);max-width:100%}.stack img+img{position:absolute;inset:0;height:100%}
.page .stack img+img{inset:0 0 auto 0;height:auto}
.diff{isolation:isolate}.diff img+img{mix-blend-mode:difference}
input{width:var(--w);max-width:100%;margin:8px 0}
</style>
H1
printf '<title>Compare: %s</title></head><body%s style="--w:%spx">\n<h1>%s</h1>\n' "$(esc "$TITLE")" "$([ $PAGE -eq 1 ] && echo ' class="page"')" "$W" "$(esc "$TITLE")"
printf '<p>Approved: %s (%s×%s). Built: %s (%s×%s).</p>\n' "$(esc "$A")" "$AW" "$AH" "$(esc "$B")" "$BW" "$BH"
[ -z "$HNOTE" ] || printf '<p>%s</p>\n' "$HNOTE"
[ "$MATCH" = 1 ] || printf '<p class="warn"><strong>Different %s.</strong> These were not captured at the same screen size. Recapture before judging; the views below are not reliable.</p>\n' "$WHY"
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
  echo "Different $WHY: approved ${AW}x${AH}, built ${BW}x${BH}. Recapture at the same screen size (D-22)." >&2
  [ $PAGE -eq 1 ] || echo "A web page that scrolls? Add --page." >&2
  exit 1
fi
[ -z "$HNOTE" ] || echo "$HNOTE"
