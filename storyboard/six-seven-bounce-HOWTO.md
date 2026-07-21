# HOWTO — Milo Six Seven Bounce (15s Short)

Sister short to classroom **Six Seven** (`60+7`). This one is **playroom + palm bounce** only.

## Files

| Step | Path |
|------|------|
| Shotlist | `storyboard/six-seven-bounce-shotlist.md` |
| Kling prompt | `storyboard/six-seven-bounce-kling-prompt.txt` |
| Gemini prompt | `inbox/frames/gemini-six-seven-bounce-prompt.txt` |
| Start frame | `frames/sixseven-bounce-start-LOCKED.png` |
| End frame | `frames/sixseven-bounce-end-LOCKED.png` |
| Lyrics / Suno | `song/six-seven-bounce-lyrics.md` |
| Karaoke ASS | `song/six-seven-bounce-hook.ass` |
| Hook audio | `audio/six-seven-bounce-hook.mp3` (+ `.wav`) |
| YouTube pack | `storyboard/six-seven-bounce-youtube.md` |

## Produce

1. **Kling** — 15s · 9:16 · Multi-Shot off · Native Audio **off**  
   Start/End = locked PNGs · paste Kling prompt as-is
2. **Audio** — use shipped `audio/six-seven-bounce-hook.mp3`  
   (or regenerate with Suno from lyrics doc)
3. **Mux**
   ```bash
   ./scripts/build_six_seven_bounce.sh path/to/kling.mp4
   ```
4. **Optional lyrics**
   ```bash
   ./scripts/burn_six_seven_bounce_lyrics.sh output/milo-six-seven-bounce-15s-1080.mp4
   ```
5. **Upload** — titles/tags in `storyboard/six-seven-bounce-youtube.md`

## Signature move

Both palms **up** → alternate left / right little lifts = Six Seven bounce.
