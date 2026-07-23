# HOWTO — Milo Kindergarten

1. **Generate video** (Kling 7s · 9:16 · Native Audio off)  
   - Frames: `frames/kinder-01…05-*-LOCKED.png`  
   - Prompt: `storyboard/milo-kindergarten-kling-prompt.txt`  
   - Multi-Shot **on** recommended (bedroom → door → classroom → friends → play)
2. **Suno** — `song/milo-kindergarten-lyrics.md` → `audio/milo-kindergarten-hook.mp3`
3. **Mux**
   ```bash
   ./scripts/build_milo_kindergarten.sh path/to/kling.mp4 audio/milo-kindergarten-hook.mp3
   ```
4. **Upload** — `storyboard/milo-kindergarten-youtube.md`
