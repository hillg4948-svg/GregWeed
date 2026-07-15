# THE BLACKWOOD FILES
## Episode 1 — The House That Appeared Overnight

Presentation-ready YouTube export for the supplied horror story.

### Main deliverable

- `exports/blackwood_files_episode_01.mp4`
- 1920 × 1080 Full HD, 16:9
- 30 fps H.264 High Profile, yuv420p
- AAC-LC stereo, 48 kHz, 160 kbps
- Runtime: approximately 9:43
- `faststart` metadata enabled for web playback
- Continuous narrator across all 20 scenes, with a restrained low horror drone underneath

### Scene package

- `assets/scenes/scene_01.jpg` through `scene_20.jpg`: final Full HD scene frames
- `assets/images/`: original generated hero stills used for the visual continuity
- `assets/audio/narration_01.mp3` through `narration_10.mp3`: narrator source clips
- `assets/captions/episode_01.srt`: optional YouTube captions
- `scene_plan.md`: scene-by-scene timing and visual plan

Each still is animated into a 30 fps shot with a very slow cinematic push-in. The opening and closing frames include the series title and episode treatment.

### Scene order

| Scene | Story beat |
|---:|---|
| 01 | Cold open: the empty field and the impossible town |
| 02 | Emily receives the unmarked envelope and photograph |
| 03 | The breaking-news report: the mansion appeared overnight |
| 04 | Emily drives through the rain toward Blackwood |
| 05 | Blackwood: a silent mountain town |
| 06 | The diner warning: “Because it listens.” |
| 07 | First view of the four-story Victorian mansion |
| 08 | The rusted gate opens; footprints lead inward only |
| 09 | The entrance hall and shifting family portraits |
| 10 | The camera flash; the portraits disappear |
| 11 | The clock strikes the wrong time; the corridor changes |
| 12 | The library book writes Emily’s movements |
| 13 | The children’s room and the names of the missing |
| 14 | The staircase grows beyond the house’s four floors |
| 15 | Emily finds an exact copy of her apartment and sees herself on TV |
| 16 | Every exit returns her to the entrance hall |
| 17 | The rusted basement door and the endless descent |
| 18 | The underground chamber of candle-filled glass jars |
| 19 | Eleanor Carter: the first visitor with Emily’s face |
| 20 | The figure, the disappearance, and the house’s warning |

### Rebuild

The checked-in build scripts are in `tools/`:

```bash
./tools/build_scene_assets.sh
./tools/build_video.sh
```

`build_video.sh` uses a local FFmpeg binary when available and otherwise resolves the bundled `imageio-ffmpeg` executable in the build environment. Temporary render segments are written to `work/` and can be removed after export.
