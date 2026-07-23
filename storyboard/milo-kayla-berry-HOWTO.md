# HOWTO — Milo × Kayla Berry Surprise

1. **Generate video** (Kling 7s · 9:16 · Native Audio off)  
   - Frames: `frames/berry-01…05-*-LOCKED.png`  
   - Prompt: `storyboard/milo-kayla-berry-kling-prompt.txt`  
   - Multi-Shot **on** (sneak → trip → splat → laugh → nuzzle)
2. **Suno** — `song/milo-kayla-berry-lyrics.md` → `audio/milo-kayla-berry-hook.mp3`
3. **Mux**
   ```bash
   ./scripts/build_milo_kayla_berry.sh path/to/kling.mp4 audio/milo-kayla-berry-hook.mp3
   ```
4. **Upload** — `storyboard/milo-kayla-berry-youtube.md`
