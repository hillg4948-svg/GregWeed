#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SCENES="$ROOT/assets/scenes"
AUDIO="$ROOT/assets/audio"
WORK="$ROOT/work"
OUT="$ROOT/exports"
FONT="/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
mkdir -p "$WORK/frames" "$WORK/segments" "$OUT"
rm -f "$WORK"/frames/*.jpg "$WORK"/segments/*.mp4 "$WORK"/narration_master.m4a "$WORK"/video_only.mp4 "$OUT"/blackwood_files_episode_01.mp4

if command -v ffmpeg >/dev/null 2>&1; then
  FFMPEG="$(command -v ffmpeg)"
else
  FFMPEG="$(python3 -c 'import imageio_ffmpeg; print(imageio_ffmpeg.get_ffmpeg_exe())')"
fi

# Add clean, readable opening and closing cards without altering the source stills.
for n in $(seq -w 1 20); do cp "$SCENES/scene_${n}.jpg" "$WORK/frames/scene_${n}.jpg"; done
convert "$WORK/frames/scene_01.jpg" \
  -font "$FONT" -fill 'rgba(255,255,255,0.96)' -stroke 'rgba(0,0,0,0.78)' -strokewidth 3 \
  -pointsize 82 -gravity north -annotate +0+92 'THE BLACKWOOD FILES' \
  -fill 'rgba(222,230,238,0.92)' -stroke 'rgba(0,0,0,0.72)' -strokewidth 2 -pointsize 30 \
  -annotate +0+202 'EPISODE 1  -  THE HOUSE THAT APPEARED OVERNIGHT' \
  "$WORK/frames/scene_01.jpg"
convert "$WORK/frames/scene_20.jpg" \
  -font "$FONT" -fill 'rgba(255,255,255,0.96)' -stroke 'rgba(0,0,0,0.82)' -strokewidth 3 \
  -pointsize 58 -gravity center -annotate +0+0 'THE HOUSE WILL RETURN' \
  -fill 'rgba(220,226,232,0.95)' -stroke 'rgba(0,0,0,0.72)' -strokewidth 2 -pointsize 28 \
  -annotate +0+86 'COME BEFORE NIGHT' \
  "$WORK/frames/scene_20.jpg"

# Slow the narration slightly for a tense, cinematic read and mix in a restrained
# synthesized low drone. The voice remains dominant and centered for YouTube.
AUDIO_INPUTS=()
AUDIO_FILTER=""
AUDIO_LABELS=""
for i in $(seq 0 9); do
  n=$(printf '%02d' $((i + 1)))
  AUDIO_INPUTS+=( -i "$AUDIO/narration_${n}.mp3" )
  AUDIO_FILTER+="[$i:a]atempo=0.85,aresample=48000[a$i];"
  AUDIO_LABELS+="[a$i]"
done
AUDIO_FILTER+="${AUDIO_LABELS}concat=n=10:v=0:a=1[voice];"
AUDIO_FILTER+="aevalsrc=0.020*sin(2*PI*49*t)+0.010*sin(2*PI*73*t):s=48000:d=600,lowpass=f=240,volume=0.70[drone];"
AUDIO_FILTER+="[voice][drone]amix=inputs=2:duration=first:weights='1 0.16',aresample=48000,volume=1.0[aout]"
"$FFMPEG" -y -hide_banner -loglevel error "${AUDIO_INPUTS[@]}" \
  -filter_complex "$AUDIO_FILTER" -map '[aout]' -c:a aac -b:a 160k -ar 48000 -ac 2 \
  "$WORK/narration_master.m4a"

# Turn every Full HD still into an animated 30 fps shot with a very slow push-in.
# Twenty shots at 29.25 seconds give the episode a deliberate, approximately ten
# minute pace while preserving narration through every scene.
for n in $(seq -w 1 20); do
  "$FFMPEG" -y -hide_banner -loglevel error \
    -loop 1 -framerate 30 -i "$WORK/frames/scene_${n}.jpg" -t 29.25 \
    -vf "scale=2048:1152:force_original_aspect_ratio=increase,crop=1920:1080,zoompan=z='min(zoom+0.00015,1.05)':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=1:fps=30:s=1920x1080,format=yuv420p" \
    -c:v libx264 -preset medium -crf 19 -profile:v high -level 4.2 -pix_fmt yuv420p -r 30 -an \
    "$WORK/segments/scene_${n}.mp4"
done

printf "file '%s'\n" "$WORK/segments/scene_01.mp4" > "$WORK/video_concat.txt"
for n in $(seq -w 2 20); do printf "file '%s'\n" "$WORK/segments/scene_${n}.mp4" >> "$WORK/video_concat.txt"; done
"$FFMPEG" -y -hide_banner -loglevel error -f concat -safe 0 -i "$WORK/video_concat.txt" -c copy -an "$WORK/video_only.mp4"

# Final YouTube-compatible MP4: H.264 High, yuv420p, AAC stereo, fast-start metadata.
"$FFMPEG" -y -hide_banner -loglevel error \
  -i "$WORK/video_only.mp4" -i "$WORK/narration_master.m4a" \
  -map 0:v:0 -map 1:a:0 -c:v copy -c:a copy -shortest \
  -metadata title='The Blackwood Files - Episode 1: The House That Appeared Overnight' \
  -metadata artist='The Blackwood Files' -metadata comment='Full HD animated horror episode with narration' \
  -movflags +faststart "$OUT/blackwood_files_episode_01.mp4"

echo "Created $OUT/blackwood_files_episode_01.mp4"
