# Milo — Six Seven Hands (Playground Short)

**Format:** 9:16 · 15s · EN · ages 2–5  
**Trend:** kids-safe “Six Seven” — **hands-only** palm swap on beat  
**Hook rule:** **“Six! Seven!” starts at 0:00** — clear, loud, sets rhythm immediately  
**Camera:** close-up on Milo’s dino hands (no face)  
**Character:** Milo — teal baby dino hands (white claw pads, pale mint palms)

## Pose lock

| Frame | Left hand | Right hand | Palms |
|-------|-----------|------------|-------|
| **Start** | **DOWN** | **UP** | Both **UP** (open to sky / viewer) |
| **End** | **UP** | **DOWN** | Both **UP** (open to sky / viewer) |

Motion: one smooth synchronized swap — right lowers while left rises. Palms stay face-up the whole time.

## Background lock

Bright sunny kids **playground**: swings, slide, sandbox / colorful play structures. Slightly **blurred** (bokeh) so hands stay sharp. Daylight, clear soft shadows, vivid playful colors.

---

## Timing (15s)

| Time | Action | Audio |
|------|--------|-------|
| 0–1s | Hold start pose (L down / R up) | **Six! Seven!** (cold open) |
| 1–12s | Smooth continuous swap on beat | Six! Seven! chant |
| 12–15s | Settle into end pose (L up / R down) | Six! Seven! |

## Frames for Kling

| Role | File |
|------|------|
| **Start** | `frames/sixseven-hands-start-LOCKED.png` |
| **End** | `frames/sixseven-hands-end-LOCKED.png` |

## Kling settings

- **15s** · **9:16** · Multi-Shot **off** · Native Audio **off**
- Paste: `storyboard/six-seven-hands-kling-prompt.txt`

## Negative / Avoid

```
human face, full body, realistic human hands, gloves, scary claws, blood, dark horror, morphing hands, extra fingers, fists, palms facing camera flat instead of up, aggressive motion, text, logo, watermark, sharp busy background, night lighting
```

## Audio

Shipped cold-open hook (Six! Seven! from 0:00):

- `audio/six-seven-hands-hook.mp3`
- `audio/six-seven-hands-hook.wav`

Optional fresh Suno: see `song/six-seven-hands-lyrics.md`

## Build

```bash
./scripts/build_six_seven_hands.sh path/to/kling.mp4
```

## YouTube

See `storyboard/six-seven-hands-youtube.md`
