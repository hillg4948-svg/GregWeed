# Sound Design & Musical Cues Specifications
## The Blackwood Files – Episode 1: The House That Appeared Overnight

This guide details the audio layer architecture, sound design stems, voice synthesis settings, and musical cues needed to achieve a Hollywood-grade cinematic horror mix for Episode 1.

---

## 1. Voice Synthesis Configuration (ElevenLabs / AI Voice Settings)

### Primary Voice: Narration / Protagonist Perspective
- **Voice Type**: Deep, velvety, composed feminine or masculine tone with subtle rasp and intimate proximity effect.
- **Settings**:
  - Stability: 55%
  - Clarity / Similarity Boost: 85%
  - Style Exaggeration: 15%
  - Voice Model: Eleven Multilingual v2
- **Audio Processing Chain**:
  1. Low-cut filter at 80Hz (removes unwanted rumble).
  2. Broad +2dB boost at 12kHz (adds air and intimacy).
  3. De-esser (suppresses sibilance).
  4. Subtle opto-compressor (3:1 ratio, smooth leveling).
  5. Short plate reverb (1.2s decay, 15% wet mix) for atmosphere.

---

## 2. Audio Stem Layers & Mix Structure

Every scene requires a balanced mix of 4 distinct audio stems:

| Stem | Description | Spatial & Processing Guidelines |
| :--- | :--- | :--- |
| **STEM 1: Narration** | Crisp, intimate story delivery | Centered, close proximity, ducked -3dB during heavy SFX |
| **STEM 2: Ambient Beds** | Low drones, wind, room tone, rainfall | Ultra-wide stereo panning, low-pass filtered in dark rooms |
| **STEM 3: Diegetic SFX** | Footsteps, doors, clock ticks, camera click | Pinpoint spatial 3D placement matching camera motion |
| **STEM 4: Musical Score** | Dissonant strings, sub-bass braams, music box | High dynamic range, swell during key plot twists |

---

## 3. Cue-by-Cue Sound & Music Index

### Cue 01: Cold Open (00:00 - 00:50)
- **Music Theme**: *"Theme of Blackwood"* – Dissonant cello drone in D minor with subterranean sub-bass pulsation (35Hz).
- **Key SFX**:
  - Low mountain wind gust (`SFX_Wind_Mountain_Deep.wav`)
  - Thunder rumble with 4-second reverb tail (`SFX_Thunder_Distant_01.wav`)

### Cue 02: Investigation & Drive (00:50 - 02:30)
- **Music Theme**: Steady rhythmic marimba pulses with low synth pads, creating investigative tension.
- **Key SFX**:
  - Paper sliding against cardboard (`SFX_Paper_Slide.wav`)
  - SUV windshield wiper swish in rhythmic 60 BPM sync (`SFX_Wiper_Sync.wav`)

### Cue 03: The Town & Diner Silence (02:30 - 03:45)
- **Music Theme**: Abrupt drop in music to pure ambient room tone, creating unsettling sensory deprivation.
- **Key SFX**:
  - Teacup rattling frantically on ceramic saucer (`SFX_Teacup_Rattle.wav`)
  - Heavy brass diner door bell & wooden latch shut (`SFX_Door_Latch_Heavy.wav`)

### Cue 04: Mansion Gates & Entrance (03:45 - 05:25)
- **Music Theme**: Creeping orchestral pitch-bends and low brass swells.
- **Key SFX**:
  - Muddy boot squelch steps (`SFX_Footsteps_Mud_Slow.wav`)
  - Rusted gate hinge screech with high resonant pitch (`SFX_Gate_Screech_Horror.wav`)
  - Heavy oak door slow creak opening (`SFX_Door_Creak_Massive.wav`)

### Cue 05: Changing Reality & Clock (05:25 - 07:05)
- **Music Theme**: Reverse tape loops of piano notes building up to a crescendo.
- **Key SFX**:
  - High voltage camera strobe flash charge & metallic shutter CLICK (`SFX_Camera_Flash_Chime.wav`)
  - Grandfather clock heavy brass gong reverberating 7 times (`SFX_Clock_Gong_Heavy.wav`)

### Cue 06: The Library & Children's Room (07:05 - 08:20)
- **Music Theme**: Haunting 8-bar music box melody played on a detuned glass celeste.
- **Key SFX**:
  - Wet ink scratching on dry parchment (`SFX_Ink_Parchment_Scratch.wav`)
  - Creaking oak floorboards of a rocking chair (`SFX_Chair_Rocking_Creak.wav`)
  - Spatially panned whisper of "Emily" floating from rear right (`SFX_Whisper_Emily_Spatial.wav`)

### Cue 07: Endless Basement & Jar Chamber (08:20 - 09:55)
- **Music Theme**: Massive orchestral "Braam" impacts paired with rising shepherd tones (endless rising pitch).
- **Key SFX**:
  - Rusted subterranean iron door groan (`SFX_Iron_Door_Heavy.wav`)
  - Rapid sequence of candle flame snuffs (`SFX_Candle_Snuff_Multi.wav`)
  - Echoing distant human screams with cavernous 5-second delay (`SFX_Scream_Echo_Cavern.wav`)

### Cue 08: Final Drop & Epilogue (09:55 - 10:15)
- **Music Theme**: Sudden drop into total silence, followed by a single low sub-bass impact drop on the final image reveal.
- **Key SFX**:
  - Ground cracking subterranean fracture sound (`SFX_Ground_Fracture.wav`)
  - Demonic vocal whisper "We've been waiting for you" (`SFX_Voice_Waiting_Close.wav`)
  - Abrupt tape stop effect (`SFX_Tape_Stop.wav`)
