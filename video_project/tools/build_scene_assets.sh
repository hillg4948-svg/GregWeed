#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
RAW="$ROOT/assets/images"
OUT="$ROOT/assets/scenes"
mkdir -p "$OUT"

resize_scene() {
  local src="$1" out="$2"
  convert "$src" -resize '1920x1080^' -gravity center -crop 1920x1080+0+0 +repage \
    -strip -sampling-factor 4:2:0 -quality 88 "$out"
}
# The first ten hero stills are AI-generated at a cinematic 16:9 ratio and upscaled
# to the requested Full HD delivery frame.
for n in 01 02 03 04 05 06 07 08 09 10; do
  src=$(find "$RAW" -name "scene_${n}_*.png" | head -1)
  resize_scene "$src" "$OUT/scene_${n}.jpg"
done

# Additional scene cards use the same visual language, character, and location
# while transforming the generated hero frames for continuity.
resize_scene "$RAW/scene_09_portraits.png" "$OUT/scene_11.jpg"
convert "$OUT/scene_11.jpg" -modulate 58,76,82 \
  -fill 'rgba(4,8,16,0.18)' -draw 'rectangle 0,0 1920,1080' \
  -fill none -stroke 'rgba(185,198,215,0.72)' -strokewidth 10 -draw 'ellipse 1595,315 145,145 0,360' \
  -stroke 'rgba(185,198,215,0.62)' -strokewidth 6 -draw 'line 1595,315 1595,220 line 1595,315 1665,365' \
  -strip -quality 88 "$OUT/scene_11.jpg"

resize_scene "$RAW/scene_09_portraits.png" "$OUT/scene_12.jpg"
convert "$OUT/scene_12.jpg" -modulate 48,65,95 \
  -fill 'rgba(0,0,8,0.28)' -draw 'rectangle 0,0 1920,1080' \
  -fill 'rgba(28,18,15,0.72)' -stroke 'rgba(112,78,52,0.82)' -strokewidth 12 \
  -draw 'roundrectangle 650,535 1270,845 28,28' \
  -fill 'rgba(238,226,196,0.76)' -stroke none -draw 'rectangle 690,565 1230,815' \
  -strip -quality 88 "$OUT/scene_12.jpg"

resize_scene "$RAW/scene_10_flash.png" "$OUT/scene_13.jpg"
convert "$OUT/scene_13.jpg" -modulate 46,54,74 \
  -fill 'rgba(0,0,0,0.32)' -draw 'rectangle 0,0 1920,1080' \
  -fill none -stroke 'rgba(190,170,150,0.44)' -strokewidth 10 \
  -draw 'ellipse 1165,712 125,202 0,360 line 1165,510 1165,915 line 1040,710 1290,710' \
  -strip -quality 88 "$OUT/scene_13.jpg"

resize_scene "$RAW/scene_07_mansion.png" "$OUT/scene_14.jpg"
convert "$OUT/scene_14.jpg" -modulate 52,62,92 \
  -fill 'rgba(0,0,4,0.18)' -draw 'rectangle 0,0 1920,1080' \
  -fill none -stroke 'rgba(206,218,238,0.56)' -strokewidth 18 \
  -draw 'polyline 620,1040 970,800 730,620 1100,405 870,205' \
  -strip -quality 88 "$OUT/scene_14.jpg"

resize_scene "$RAW/scene_02_photo.png" "$OUT/scene_15.jpg"
convert "$OUT/scene_15.jpg" -modulate 50,72,92 \
  -fill 'rgba(0,0,8,0.16)' -draw 'rectangle 0,0 1920,1080' \
  -fill 'rgba(14,19,26,0.86)' -stroke 'rgba(70,80,95,0.9)' -strokewidth 10 \
  -draw 'rectangle 1320,470 1810,820' -fill 'rgba(52,65,75,0.9)' -stroke none -draw 'rectangle 1350,500 1780,760' \
  -strip -quality 88 "$OUT/scene_15.jpg"

resize_scene "$RAW/scene_04_road.png" "$OUT/scene_16.jpg"
convert "$OUT/scene_16.jpg" -modulate 46,58,80 \
  -fill 'rgba(0,0,0,0.25)' -draw 'rectangle 0,0 1920,1080' \
  -fill none -stroke 'rgba(217,230,236,0.55)' -strokewidth 9 -draw 'roundrectangle 1120,530 1680,900 52,52' \
  -fill 'rgba(3,6,10,0.64)' -stroke none -draw 'roundrectangle 1160,570 1640,770 34,34' \
  -strip -quality 88 "$OUT/scene_16.jpg"

resize_scene "$RAW/scene_08_gate.png" "$OUT/scene_17.jpg"
convert "$OUT/scene_17.jpg" -modulate 34,46,76 \
  -fill 'rgba(0,0,4,0.36)' -draw 'rectangle 0,0 1920,1080' \
  -fill 'rgba(18,21,27,0.65)' -stroke 'rgba(126,135,145,0.7)' -strokewidth 14 \
  -draw 'rectangle 850,320 1110,1080' -fill 'rgba(2,4,7,0.9)' -stroke none -draw 'rectangle 890,360 1070,1080' \
  -strip -quality 88 "$OUT/scene_17.jpg"

resize_scene "$RAW/scene_01_field.png" "$OUT/scene_18.jpg"
convert "$OUT/scene_18.jpg" -modulate 30,52,74 \
  -fill 'rgba(0,0,4,0.28)' -draw 'rectangle 0,0 1920,1080' \
  -fill 'rgba(19,23,28,0.75)' -stroke 'rgba(136,112,74,0.72)' -strokewidth 10 \
  -draw 'rectangle 1220,330 1530,875' \
  -fill 'rgba(255,184,64,0.78)' -stroke none -draw 'circle 1375,780 1425,780 circle 1375,645 1403,645' \
  -strip -quality 88 "$OUT/scene_18.jpg"

resize_scene "$RAW/scene_09_portraits.png" "$OUT/scene_19.jpg"
convert "$OUT/scene_19.jpg" -modulate 38,48,68 \
  -fill 'rgba(0,0,0,0.36)' -draw 'rectangle 0,0 1920,1080' \
  -fill 'rgba(62,43,37,0.78)' -stroke 'rgba(166,140,98,0.84)' -strokewidth 14 \
  -draw 'rectangle 710,155 1210,900' -fill 'rgba(10,12,16,0.82)' -stroke none -draw 'ellipse 960,425 135,145 0,360' \
  -fill 'rgba(177,198,206,0.48)' -stroke none -draw 'ellipse 907,407 23,28 0,360 ellipse 1012,407 23,28 0,360' \
  -strip -quality 88 "$OUT/scene_19.jpg"

resize_scene "$RAW/scene_07_mansion.png" "$OUT/scene_20.jpg"
convert "$OUT/scene_20.jpg" -modulate 28,42,62 \
  -fill 'rgba(0,0,0,0.46)' -draw 'rectangle 0,0 1920,1080' \
  -fill 'rgba(224,229,218,0.52)' -stroke none -draw 'ellipse 440,280 130,130 0,360' \
  -strip -quality 88 "$OUT/scene_20.jpg"

echo "Built $(find "$OUT" -name '*.jpg' | wc -l) Full HD scene images in $OUT"
