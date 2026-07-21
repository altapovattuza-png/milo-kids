# HOWTO — Milo Six Seven Hands (Playground)

## 1. Kling
- Start: `frames/sixseven-hands-start-LOCKED.png` (L↓ R↑, palms up)
- End: `frames/sixseven-hands-end-LOCKED.png` (L↑ R↓, palms up)
- Prompt: `storyboard/six-seven-hands-kling-prompt.txt`
- 15s · 9:16 · Native Audio **off** · Multi-Shot **off**

## 2. Audio
Use shipped `audio/six-seven-hands-hook.mp3` — **Six! Seven! from 0:00**.  
Or regenerate in Suno from `song/six-seven-hands-lyrics.md` (must cold-open on Six! Seven!).

## 3. Mux
```bash
./scripts/build_six_seven_hands.sh path/to/kling.mp4
```

## 4. Upload
Titles/description: `storyboard/six-seven-hands-youtube.md`
