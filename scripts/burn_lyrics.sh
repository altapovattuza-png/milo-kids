#!/usr/bin/env bash
# Burn colorful karaoke-style lyrics onto a lip-sync video (NO dark subtitle bar).
# Usage:
#   ./scripts/burn_lyrics.sh path/to/lipsync.mp4 path/to/song.wav
set -euo pipefail

ROOT="/Users/arturaltapov/Projects/milo-kids"
FF="$ROOT/bin/ffmpeg"
IN_VID="${1:?lip-sync video required}"
IN_AUD="${2:?song wav/mp3 required}"
ASS="$ROOT/song/brush-lyrics.ass"
OUT="$ROOT/output/milo-brush-lipsync-final.mp4"

# Escape path for ffmpeg force_style / ass filter on macOS
ASS_ESC=$(python3 -c "import pathlib; print(pathlib.Path('$ASS').as_posix().replace(':', '\\\\:'))")

"$FF" -y -i "$IN_VID" -i "$IN_AUD" \
  -vf "ass=${ASS_ESC}" \
  -c:v libx264 -pix_fmt yuv420p -preset medium -crf 18 \
  -c:a aac -b:a 192k -shortest \
  "$OUT"

echo "Wrote $OUT"
open "$OUT"
