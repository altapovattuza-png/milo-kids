#!/usr/bin/env bash
# Upscale Kling (or any) six-seven clip to 1080x1920 and mux kids hook audio.
# Usage:
#   ./scripts/build_six_seven.sh path/to/kling.mp4
#   ./scripts/build_six_seven.sh path/to/kling.mp4 path/to/custom-hook.mp3
set -euo pipefail

ROOT="/Users/arturaltapov/Projects/milo-kids"
FF="$ROOT/bin/ffmpeg"
VID="${1:?Kling mp4 required}"
AUD="${2:-$ROOT/audio/six-seven-hook.mp3}"
OUT="$ROOT/output/milo-six-seven-15s-1080.mp4"
DESK="$HOME/Desktop/kids-characters/milo-six-seven-15s-1080.mp4"

mkdir -p "$ROOT/output" "$HOME/Desktop/kids-characters"

"$FF" -y -i "$VID" -i "$AUD" \
  -filter_complex "\
[0:v]scale=1080:1920:force_original_aspect_ratio=increase:flags=lanczos,\
crop=1080:1920,\
unsharp=5:5:0.55:5:5:0.0,\
fps=30,format=yuv420p[v];\
[1:a]aformat=sample_rates=44100:channel_layouts=stereo,\
afade=t=in:d=0.08,afade=t=out:st=14.3:d=0.6[a]" \
  -map "[v]" -map "[a]" \
  -c:v libx264 -preset slow -crf 16 -profile:v high \
  -c:a aac -b:a 192k \
  -movflags +faststart -shortest \
  "$OUT"

cp "$OUT" "$DESK"
ls -lh "$OUT"
"$FF" -i "$OUT" 2>&1 | rg "Duration|Stream|Video|Audio" || true
open "$OUT"
echo "DONE: $OUT"
