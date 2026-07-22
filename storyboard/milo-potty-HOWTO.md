# HOWTO — Milo Potty Time

1. **Kling** 15s · 9:16 · Native Audio off · Multi-Shot off  
   - Start: `frames/potty-start-LOCKED.png`  
   - End: `frames/potty-end-LOCKED.png`  
   - Mid ref: `frames/potty-mid-LOCKED.png`  
   - Prompt: `storyboard/milo-potty-kling-prompt.txt`
2. **Suno** — `song/milo-potty-lyrics.md` → save as `audio/milo-potty-hook.mp3`
3. **Mux**
   ```bash
   ./scripts/build_milo_potty.sh path/to/kling.mp4 audio/milo-potty-hook.mp3
   ```
4. **Upload** — `storyboard/milo-potty-youtube.md`
