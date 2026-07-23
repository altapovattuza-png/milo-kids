# HOWTO — Milo Wash Hands

1. **Generate video** (Kling 7–10s · 9:16 · Native Audio off)  
   - Frames: `frames/wash-01…05-*-LOCKED.png`  
   - Prompt: `storyboard/milo-wash-hands-kling-prompt.txt`  
   - Multi-Shot **on** recommended (playground → room → sink → table)
2. **Suno** — `song/milo-wash-hands-lyrics.md` → `audio/milo-wash-hands-hook.mp3`
3. **Mux**
   ```bash
   ./scripts/build_milo_wash_hands.sh path/to/kling.mp4 audio/milo-wash-hands-hook.mp3
   ```
4. **Upload** — `storyboard/milo-wash-hands-youtube.md`
