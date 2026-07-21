#!/usr/bin/env bash
# Burn six-seven-bounce ASS lyrics onto a muxed (or lip-sync) video.
# Usage:
#   ./scripts/burn_six_seven_bounce_lyrics.sh path/to/video.mp4 [path/to/audio]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [[ -x "$ROOT/bin/ffmpeg" ]]; then
  FF="$ROOT/bin/ffmpeg"
elif command -v ffmpeg >/dev/null 2>&1; then
  FF="$(command -v ffmpeg)"
else
  echo "ffmpeg not found" >&2
  exit 1
fi

IN_VID="${1:?video required}"
IN_AUD="${2:-}"
ASS="$ROOT/song/six-seven-bounce-hook.ass"
OUT="$ROOT/output/milo-six-seven-bounce-lyrics-1080.mp4"
ASS_ESC=$(python3 -c "import pathlib; print(pathlib.Path('$ASS').as_posix().replace(':', r'\\:'))")

mkdir -p "$ROOT/output"

if [[ -n "$IN_AUD" ]]; then
  "$FF" -y -i "$IN_VID" -i "$IN_AUD" \
    -vf "ass=${ASS_ESC}" \
    -c:v libx264 -pix_fmt yuv420p -preset medium -crf 18 \
    -c:a aac -b:a 192k -shortest \
    "$OUT"
else
  "$FF" -y -i "$IN_VID" \
    -vf "ass=${ASS_ESC}" \
    -c:v libx264 -pix_fmt yuv420p -preset medium -crf 18 \
    -c:a copy \
    "$OUT"
fi

echo "Wrote $OUT"
