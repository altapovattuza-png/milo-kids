#!/usr/bin/env bash
# Build Milo Six Seven Playground Shorts: 9:16 + cold-open Six-Seven hook + ASS.
# Usage: ./scripts/build_six_seven_playground.sh path/to/kling.mp4 [hook.mp3]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FF="$(command -v ffmpeg)"
VID="${1:?Kling mp4 required}"
AUD="${2:-$ROOT/audio/six-seven-playground-hook.mp3}"
ASS="$ROOT/song/six-seven-playground-hook.ass"
OUT="$ROOT/output/milo-six-seven-playground-15s-1080.mp4"
[[ -f "$AUD" ]] || { echo "Missing $AUD" >&2; exit 1; }
mkdir -p "$ROOT/output"
ASS_ESC=$(python3 -c "import pathlib; print(pathlib.Path('$ASS').as_posix().replace(':', r'\\:'))")
"$FF" -y -i "$VID" -i "$AUD" -filter_complex "\
[0:v]scale=1080:1920:force_original_aspect_ratio=increase:flags=lanczos,\
crop=1080:1920,unsharp=5:5:0.45:5:5:0.0,fps=30,format=yuv420p[base];\
[base]ass=${ASS_ESC}[v];\
[1:a]aformat=sample_rates=44100:channel_layouts=stereo,\
afade=t=in:d=0.02,afade=t=out:st=14.3:d=0.6,volume=1.15[a]" \
  -map "[v]" -map "[a]" \
  -c:v libx264 -preset medium -crf 17 -profile:v high \
  -c:a aac -b:a 192k -movflags +faststart -shortest \
  "$OUT"
ls -lh "$OUT"
echo "DONE: $OUT"
