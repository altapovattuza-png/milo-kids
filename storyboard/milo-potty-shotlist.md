# Milo — Potty Time! (YouTube Short)

**Format:** 9:16 · ~12–15s · EN · ages 2–5  
**Concept:** funny potty-training micro-story — discomfort → idea → happy dash to blue potty  
**Character:** Milo — light-teal baby dino, mint belly, yellow spikes, white cap, soft preschool 3D  
**Tone:** charming, humorous, preschool-safe (no gross-out)

## Emotion beat map

| Time | Emotion / Action |
|------|------------------|
| 0–3s | Innocent happy stand in cozy sunlit kids room |
| 3–7s | Mild tummy discomfort — gently holds belly (cute wince, not scary) |
| 7–10s | Eyes light up + big smile — thought of shiny blue potty (bubble/flash) |
| 10–15s | Relieved joy — impatient toddle toward shiny blue potty |

## Frames

| Role | File | Pose |
|------|------|------|
| **Start** | `frames/potty-start-LOCKED.png` | Innocent stand, calm smile |
| **Mid** | `frames/potty-mid-LOCKED.png` | Holds tummy, soft discomfort |
| **End** | `frames/potty-end-LOCKED.png` | Happy toddle to shiny blue potty |

## Room lock

Cozy sunlit kids bedroom: pastel walls, warm morning window light, soft toys/shelf, colorful rug. Keep room identity locked Start→End.

## Kling settings

- **15s** (or 10s) · **9:16** · Multi-Shot **off** · Native Audio **off**
- Start + End locked frames (Mid optional as style ref)
- Prompt: `storyboard/milo-potty-kling-prompt.txt`

## Negative / Avoid

```
scary pain, crying hard, toilet humor graphic, pee/poop visuals, realistic toilet, human face, morphing face, dark horror, logo, watermark, text overlays, adult jokes
```

## Audio

Suno: `song/milo-potty-lyrics.md`  
ASS: `song/milo-potty-hook.ass`

## Build

```bash
./scripts/build_milo_potty.sh path/to/kling.mp4 path/to/hook.mp3
```

## YouTube

`storyboard/milo-potty-youtube.md`
