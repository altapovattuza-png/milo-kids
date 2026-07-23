# HOWTO — Milo Kindergarten

1. **Generate video** (Kling 7s · 9:16 · Native Audio off)  
   - Frames: `frames/kinder-01…05-*-LOCKED.png`  
   - Prompt: `storyboard/milo-kindergarten-kling-prompt.txt`  
   - Multi-Shot **on** recommended (bedroom → door → classroom → friends → play)
2. **Suno** — `song/milo-kindergarten-lyrics.md` → `audio/milo-kindergarten-hook.mp3`
3. **Mux (final Short + karaoke + subscribe CTA)**
   ```bash
   # drop Kling + Suno into inbox/final/ then:
   ./scripts/build_milo_kindergarten_final.sh \
     inbox/final/milo-kindergarten-kling.mp4 \
     inbox/final/milo-kindergarten-song.mp3
   ```
   Output: `output/milo-kindergarten-FINAL-1080.mp4`
4. **Upload** — `storyboard/milo-kindergarten-youtube.md`
