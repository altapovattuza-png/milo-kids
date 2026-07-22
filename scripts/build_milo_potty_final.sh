#!/usr/bin/env bash
# Final Milo Potty Shorts: 9:16 + hook + ASS + subscribe CTA.
# Usage: ./scripts/build_milo_potty_final.sh [kling.mp4] [song.mp3]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FF="$(command -v ffmpeg)"
VID="${1:-$ROOT/inbox/final/milo-potty-kling.mp4}"
AUD="${2:-$ROOT/inbox/final/milo-potty-song.mp3}"
CTA="$ROOT/frames/subscribe-cta-arrow.png"
ASS="$ROOT/song/milo-potty-final.ass"
OUT="$ROOT/output/milo-potty-FINAL-1080.mp4"
mkdir -p "$ROOT/output" /tmp/potty-final
"$FF" -y -ss 9.55 -t 15.04 -i "$AUD" \
  -af "volume=1.2,afade=t=in:d=0.05,afade=t=out:st=14.4:d=0.55,loudnorm=I=-12:TP=-1.2:LRA=9" \
  -ar 44100 -ac 2 /tmp/potty-final/hook15.wav
ASS_ESC=$(python3 -c "import pathlib; print(pathlib.Path('$ASS').as_posix().replace(':', r'\\:'))")
"$FF" -y -i "$VID" -i /tmp/potty-final/hook15.wav -i "$CTA" -filter_complex "\
[0:v]scale=1080:1920:force_original_aspect_ratio=increase:flags=lanczos,\
crop=1080:1920,unsharp=5:5:0.4:5:5:0.0,fps=30,format=yuv420p[base];\
[base]ass=${ASS_ESC}[lyrics];\
[2:v]format=rgba[cta];\
[lyrics][cta]overlay=x='628+14*sin(2*PI*t*2.4)':y='790+6*sin(2*PI*t*3.1)':enable='gte(t,0.5)':format=auto[ov];\
[ov]format=yuv420p[vout];\
[1:a]aformat=sample_rates=44100:channel_layouts=stereo[a]" \
  -map "[vout]" -map "[a]" \
  -c:v libx264 -preset medium -crf 17 -profile:v high \
  -c:a aac -b:a 192k -movflags +faststart -shortest \
  "$OUT"
ls -lh "$OUT"; echo "DONE: $OUT"
