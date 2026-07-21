#!/usr/bin/env bash
set -euo pipefail

ROOT="/Users/arturaltapov/Projects/milo-kids"
FF="$ROOT/bin/ffmpeg"
FRAMES="$ROOT/frames"
AUDIO="$ROOT/audio"
SEG="$ROOT/output/segments"
OUT="$ROOT/output"
FONT="/System/Library/Fonts/Supplemental/Arial Bold.ttf"
[[ -f "$FONT" ]] || FONT="/System/Library/Fonts/Helvetica.ttc"

mkdir -p "$AUDIO" "$SEG" "$OUT"
VOICE="Junior"

# --- Voice lines timed to shots ---
# shot durations: 3 5 5 5 6 8 4 = 36s
say -v "$VOICE" -r 175 -o "$AUDIO/01.aiff" "Time to brush our teeth!"
say -v "$VOICE" -r 170 -o "$AUDIO/02.aiff" "Squeeze… a little paste."
say -v "$VOICE" -r 185 -o "$AUDIO/03.aiff" "Brush, brush, brush — up and down!"
say -v "$VOICE" -r 185 -o "$AUDIO/04.aiff" "Brush, brush, brush — all around!"
say -v "$VOICE" -r 175 -o "$AUDIO/05.aiff" "Spit! All clean!"
say -v "$VOICE" -r 175 -o "$AUDIO/06.aiff" "My teeth feel so happy! Your turn — brush with me!"
say -v "$VOICE" -r 170 -o "$AUDIO/07.aiff" "See you tomorrow!"

# Convert to wav + pad each clip into its shot slot with silence
pad_clip() {
  local n="$1" dur="$2"
  "$FF" -y -i "$AUDIO/${n}.aiff" -af "apad=whole_dur=${dur}" -ar 44100 -ac 1 "$AUDIO/${n}.wav" 2>/dev/null
}

pad_clip 01 3
pad_clip 02 5
pad_clip 03 5
pad_clip 04 5
pad_clip 05 6
pad_clip 06 8
pad_clip 07 4

# Concat voice
"$FF" -y -i "$AUDIO/01.wav" -i "$AUDIO/02.wav" -i "$AUDIO/03.wav" -i "$AUDIO/04.wav" \
  -i "$AUDIO/05.wav" -i "$AUDIO/06.wav" -i "$AUDIO/07.wav" \
  -filter_complex "[0:a][1:a][2:a][3:a][4:a][5:a][6:a]concat=n=7:v=0:a=1[a]" \
  -map "[a]" "$AUDIO/vo_full.wav" 2>/dev/null

# Soft xylophone-ish bed (simple tones)
"$FF" -y -f lavfi -i "sine=frequency=523:duration=36" -f lavfi -i "sine=frequency=659:duration=36" \
  -filter_complex "[0]volume=0.03[a];[1]volume=0.02,adelay=500|500[b];[a][b]amix=inputs=2:duration=longest,afade=t=in:st=0:d=1,afade=t=out:st=34:d=2" \
  "$AUDIO/bed.wav" 2>/dev/null

"$FF" -y -i "$AUDIO/vo_full.wav" -i "$AUDIO/bed.wav" \
  -filter_complex "[0:a]volume=1.2[v];[1:a]volume=0.35[b];[v][b]amix=inputs=2:duration=first:dropout_transition=2" \
  "$AUDIO/mix.wav" 2>/dev/null

make_seg() {
  local img="$1" dur="$2" text="$3" out="$4"
  local frames
  frames=$(python3 -c "print(int(${dur}*30))")
  # gentle zoom + centered kids text
  "$FF" -y -loop 1 -i "$img" -vf "\
scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,\
zoompan=z='min(1.08,1+0.0015*on)':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=${frames}:s=1080x1920:fps=30,\
drawbox=x=0:y=ih*0.78:w=iw:h=ih*0.12:color=black@0.35:t=fill,\
drawtext=fontfile='${FONT}':text='${text}':fontcolor=white:fontsize=72:borderw=4:bordercolor=black@0.5:\
x=(w-text_w)/2:y=h*0.82" \
    -t "$dur" -c:v libx264 -pix_fmt yuv420p -an "$out" 2>/dev/null
}

make_seg "$FRAMES/shot01-hook.png"         3 "BRUSH!"       "$SEG/01.mp4"
make_seg "$FRAMES/shot02-paste.png"        5 "PASTE"        "$SEG/02.mp4"
make_seg "$FRAMES/shot03-brush-up.png"     5 "UP"           "$SEG/03.mp4"
make_seg "$FRAMES/shot04-brush-around.png" 5 "ALL AROUND"   "$SEG/04.mp4"
make_seg "$FRAMES/shot05-all-clean.png"    6 "ALL CLEAN!"   "$SEG/05.mp4"
make_seg "$FRAMES/shot06-happy.png"        8 "GREAT JOB!"   "$SEG/06.mp4"
make_seg "$FRAMES/shot07-outro.png"        4 "MILO"         "$SEG/07.mp4"

# concat list
cat > "$SEG/list.txt" <<EOF
file '01.mp4'
file '02.mp4'
file '03.mp4'
file '04.mp4'
file '05.mp4'
file '06.mp4'
file '07.mp4'
EOF

"$FF" -y -f concat -safe 0 -i "$SEG/list.txt" -c copy "$OUT/video_silent.mp4" 2>/dev/null

"$FF" -y -i "$OUT/video_silent.mp4" -i "$AUDIO/mix.wav" -c:v copy -c:a aac -b:a 192k -shortest \
  "$OUT/milo-brush-your-teeth-short.mp4" 2>/dev/null

ls -lh "$OUT/milo-brush-your-teeth-short.mp4"
"$FF" -i "$OUT/milo-brush-your-teeth-short.mp4" 2>&1 | rg "Duration|Stream|Video|Audio" || true
echo "DONE: $OUT/milo-brush-your-teeth-short.mp4"
