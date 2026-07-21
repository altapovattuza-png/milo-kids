#!/usr/bin/env bash
# Build ~60s Milo story: Kling clip + Ken Burns frames + song
set -euo pipefail

ROOT="/Users/arturaltapov/Projects/milo-kids"
FF="$ROOT/bin/ffmpeg"
FRAMES="$ROOT/frames"
SEG="$ROOT/output/minute_seg"
OUT="$ROOT/output"
AUD_IN="${1:-/Users/arturaltapov/Downloads/Brush with Milo-2.mp3}"
KLING_IN="${2:-/Users/arturaltapov/Downloads/kling_20260721_VIDEO_Same_chara_2286_0.mp4}"
FINAL="$OUT/milo-brush-minute.mp4"
W=1080
H=1920
FPS=30
XFADE=0.7

mkdir -p "$SEG" "$OUT" "$ROOT/audio"
cp -f "$AUD_IN" "$ROOT/audio/brush-with-milo-2.mp3"

# --- Audio: first 60s, soft fades ---
"$FF" -y -i "$AUD_IN" -vn -t 60 \
  -af "afade=t=in:st=0:d=0.6,afade=t=out:st=57.5:d=2.5" \
  -ar 44100 -ac 2 "$ROOT/audio/brush-minute-60.wav"

# --- Helper: Ken Burns still → 1080x1920 ---
kb() {
  local img="$1" dur="$2" out="$3" zoom_end="${4:-1.10}"
  local frames
  frames=$(python3 -c "print(int(${dur}*${FPS}))")
  "$FF" -y -loop 1 -i "$img" -vf "\
scale=${W}:${H}:force_original_aspect_ratio=increase,\
crop=${W}:${H},\
zoompan=z='1+(${zoom_end}-1)*on/${frames}':\
x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':\
d=${frames}:s=${W}x${H}:fps=${FPS}" \
    -t "$dur" -r "$FPS" -c:v libx264 -pix_fmt yuv420p -an "$out"
}

# --- Seg 0: Kling live clip, slight slow-mo to ~7s, fit 9:16 ---
"$FF" -y -i "$KLING_IN" -vf "\
setpts=1.35*PTS,\
scale=${W}:${H}:force_original_aspect_ratio=increase,\
crop=${W}:${H},\
fps=${FPS}" \
  -t 7 -an -c:v libx264 -pix_fmt yuv420p "$SEG/00_kling.mp4"

# Story beats (sum ≈ 63s; after xfades ≈ 60s)
kb "$FRAMES/shot03-brush-up.png"     10 "$SEG/01_brush_up.mp4"     1.12
kb "$FRAMES/shot04-brush-around.png" 10 "$SEG/02_circles.mp4"      1.11
kb "$FRAMES/milo-lipsync-hero.png"   10 "$SEG/03_sing.mp4"         1.08
kb "$FRAMES/shot05-all-clean.png"     9 "$SEG/04_clean.mp4"        1.10
kb "$FRAMES/shot06-happy.png"         9 "$SEG/05_happy.mp4"        1.09
kb "$FRAMES/shot07-outro.png"         8 "$SEG/06_outro.mp4"        1.07

# --- Smooth xfade chain ---
# offsets: cumulative start of next clip minus previous xfades
# d0=7, d1=10, d2=10, d3=10, d4=9, d5=9, d6=8
python3 - <<'PY' > "$SEG/xfade_filter.txt"
durs = [7, 10, 10, 10, 9, 9, 8]
xf = 0.7
labels_in = [f"[{i}:v]" for i in range(len(durs))]
parts = []
cur = labels_in[0]
offset = 0.0
for i in range(1, len(durs)):
    offset += durs[i - 1] - xf
    out = f"[v{i}]" if i < len(durs) - 1 else "[vout]"
    parts.append(
        f"{cur}{labels_in[i]}xfade=transition=fade:duration={xf}:offset={offset:.3f}{out}"
    )
    cur = out
print(";".join(parts))
print(f"# expected duration ≈ {sum(durs) - (len(durs)-1)*xf:.2f}s", file=__import__('sys').stderr)
PY

FILTER=$(grep -v '^#' "$SEG/xfade_filter.txt" | head -1)

"$FF" -y \
  -i "$SEG/00_kling.mp4" \
  -i "$SEG/01_brush_up.mp4" \
  -i "$SEG/02_circles.mp4" \
  -i "$SEG/03_sing.mp4" \
  -i "$SEG/04_clean.mp4" \
  -i "$SEG/05_happy.mp4" \
  -i "$SEG/06_outro.mp4" \
  -filter_complex "$FILTER" \
  -map "[vout]" -c:v libx264 -pix_fmt yuv420p -r "$FPS" \
  "$SEG/story_silent.mp4"

# --- Mux song ---
"$FF" -y -i "$SEG/story_silent.mp4" -i "$ROOT/audio/brush-minute-60.wav" \
  -c:v libx264 -pix_fmt yuv420p -preset medium -crf 18 \
  -c:a aac -b:a 192k -shortest \
  "$FINAL"

echo "=== DONE ==="
ls -lh "$FINAL"
"$FF" -i "$FINAL" 2>&1 | rg "Duration|Stream|Video|Audio" || true
open "$FINAL"
