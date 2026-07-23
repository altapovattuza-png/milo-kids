#!/usr/bin/env bash
# Build Milo Kindergarten Shorts: 9:16 + hook + ASS.
# Usage: ./scripts/build_milo_kindergarten.sh path/to/kling.mp4 path/to/hook.mp3
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FF="$(command -v ffmpeg)"
VID="${1:?Kling mp4 required}"
AUD="${2:?Hook mp3/wav required}"
ASS="$ROOT/song/milo-kindergarten-hook.ass"
OUT="$ROOT/output/milo-kindergarten-1080.mp4"
mkdir -p "$ROOT/output"
ASS_ESC=$(python3 -c "import pathlib; print(pathlib.Path('$ASS').as_posix().replace(':', r'\\:'))")
"$FF" -y -i "$VID" -i "$AUD" -filter_complex "\
[0:v]scale=1080:1920:force_original_aspect_ratio=increase:flags=lanczos,\
crop=1080:1920,unsharp=5:5:0.4:5:5:0.0,fps=30,format=yuv420p[base];\
[base]ass=${ASS_ESC}[v];\
[1:a]aformat=sample_rates=44100:channel_layouts=stereo,\
afade=t=in:d=0.05,afade=t=out:st=6.5:d=0.5[a]" \
  -map "[v]" -map "[a]" \
  -c:v libx264 -preset medium -crf 17 -profile:v high \
  -c:a aac -b:a 192k -movflags +faststart -shortest \
  "$OUT"
ls -lh "$OUT"; echo "DONE: $OUT"
