#!/usr/bin/env bash
# Final Milo Kindergarten Shorts: 9:16 + synced hook + ASS + subscribe CTA.
# Usage: ./scripts/build_milo_kindergarten_final.sh [kling.mp4] [song.mp3]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FF="$(command -v ffmpeg)"
VID="${1:-$ROOT/inbox/final/milo-kindergarten-kling.mp4}"
AUD="${2:-$ROOT/audio/milo-kindergarten-final-10s.mp3}"
CTA="$ROOT/frames/subscribe-cta-arrow.png"
ASS="$ROOT/song/milo-kindergarten-final.ass"
OUT="$ROOT/output/milo-kindergarten-FINAL-1080.mp4"
mkdir -p "$ROOT/output" /tmp/kinder-final

# If a full Suno source is passed, time-stretch the lyric pass into a 10s hook.
if [[ "$AUD" == *"song-src"* ]] || [[ "$AUD" == *"song.mp3" && "$AUD" != *"final-10s"* ]]; then
  "$FF" -y -i "$AUD" -ss 0 -t 19.44 \
    -af "rubberband=tempo=1.944:pitch=1.0,afade=t=in:d=0.04,afade=t=out:st=9.35:d=0.55,loudnorm=I=-12:TP=-1.2:LRA=9" \
    -ar 44100 -ac 2 -t 10.00 /tmp/kinder-final/hook10.wav
  AUD=/tmp/kinder-final/hook10.wav
fi

ASS_ESC=$(python3 -c "import pathlib; print(pathlib.Path('$ASS').as_posix().replace(':', r'\\:'))")

# CTA: TAP / SUBSCRIBE arrow on the right, tip aimed at Shorts subscribe button.
# Graphic is 420x200; tip sits near x≈1040, mid-right rail (~y 850).
"$FF" -y -i "$VID" -i "$AUD" -i "$CTA" -filter_complex "\
[0:v]scale=1080:1920:force_original_aspect_ratio=increase:flags=lanczos,\
crop=1080:1920,unsharp=5:5:0.4:5:5:0.0,fps=30,format=yuv420p[base];\
[base]ass=${ASS_ESC}[lyrics];\
[2:v]format=rgba,scale=420:200[cta];\
[lyrics][cta]overlay=x='655+12*sin(2*PI*t*2.4)':y='740+6*sin(2*PI*t*3.1)':enable='gte(t,0.45)':format=auto[ov];\
[ov]format=yuv420p[vout];\
[1:a]aformat=sample_rates=44100:channel_layouts=stereo,\
afade=t=in:d=0.03,afade=t=out:st=9.4:d=0.5[a]" \
  -map "[vout]" -map "[a]" \
  -c:v libx264 -preset medium -crf 17 -profile:v high \
  -c:a aac -b:a 192k -movflags +faststart -shortest \
  "$OUT"
ls -lh "$OUT"
echo "DONE: $OUT"
