#!/usr/bin/env bash
# Run from repository root with ImageMagick 7. Coordinates refer to these sheets only.
set -eu
studies=art_source/studies
refs=art_source/references
arena=game/environments/sacred_ziggurat
sprite() {
    local name=$1 group=$2 crop=$3 height=$4 portrait=${5:-}
    local source=demons
    if [[ $group == characters ]]; then source=champions; fi
    local bounds
    bounds=$(magick "$studies/$source.png" -crop "$crop" +repage -alpha extract -threshold 5% -format "%@" info:)
    magick "$studies/$source.png" -crop "$crop" +repage -crop "$bounds" +repage \
        -resize "x$height" -gravity south -background none -extent 512x430 \
        -gravity north -extent 512x512 "PNG32:game/$group/$name/$name.png"
    if [[ $portrait ]]; then
        magick "$studies/$source.png" -crop "240x240+$portrait" +repage \
            -resize 192x192 "PNG32:game/characters/$name/portrait.png"
    fi
}
sprite enkidu characters 434x887+0+0 336 153+143
sprite ishtar characters 447x887+434+0 378 548+94
sprite ninsuns_heir characters 428x887+881+0 366 970+129
sprite gilgamesh characters 451x887+1323+0 420 1430+29
sprite basmu enemies 724x724+0+0 230
sprite ugallu enemies 724x724+724+0 398
sprite mushussu enemies 724x724+1448+0 410

# Register hand-traced mattes at half-size reference coordinates.
cutout() {
    magick "$refs/image$1.png" \( -size 1672x941 xc:black -fill white \
        -draw "scale 2,2 polygon $2" \) -alpha off -compose CopyOpacity -composite -compose Over \
        -background none "${@:4}" "PNG32:game/$3.png"
}
item() {
    cutout 6 "$2" "objects/$1" -trim +repage -resize 232x232 -gravity center -extent 256x256
}
item chaos_shard/chaos_shard '80,58 137,91 160,138 157,201 86,157 69,129 80,108'
item pickups/anu_light_small '306,52 315,95 349,73 327,106 366,116 326,125 349,161 315,139 306,181 296,138 263,161 284,126 244,117 285,106 263,74 296,95'
item pickups/anu_light_large '510,21 524,82 575,49 541,99 601,114 541,128 575,178 524,145 510,204 495,145 447,178 480,128 418,114 480,99 447,49 496,82'
item pickups/tablet_shard '650,193 652,156 681,122 689,99 731,55 789,44 780,132 752,158 736,183 665,201'
magick "$studies/storm.png" -resize 1920x1080! "$arena/storm.png"
plane() {
    cutout 7 "$2" "environments/sacred_ziggurat/$1" -resize 1920x1080!
}
plane distant_city '0,209 130,207 149,166 168,164 170,147 183,146 183,130 197,130 197,119 235,120 240,147 260,152 260,166 277,171 281,190 311,219 330,222 350,239 395,254 429,260 442,244 451,259 489,265 529,252 553,257 581,232 593,233 605,254 729,265 761,237 778,233 788,256 836,250 836,386 0,386'
plane river '625,292 665,289 690,300 836,305 836,386 630,386 609,356 707,327 676,300'
plane gate '0,129 39,146 39,179 103,205 103,279 162,300 179,335 225,340 225,239 253,241 253,231 298,231 298,259 331,259 331,237 396,237 396,277 442,282 485,290 485,331 534,335 550,307 580,314 615,313 615,345 667,385 0,386'
plane banner '31,149 34,10 40,10 40,60 101,92 105,145 139,164 107,156 147,201 107,178 84,144 91,180 55,139 43,75 37,151'
magick "$refs/image7.png" -crop 1672x135+0+783 +repage -resize 1920x100! "$arena/platform.png"
# Keep high-value saturated marks, key out neutral paper for the effect studies.
effect() {
    magick "$refs/image8.png" -crop "$2" +repage \
        \( +clone -colorspace HSL -channel G -separate +channel -set colorspace Gray -level 15%,34% \) \
        -alpha off -compose CopyOpacity -composite -compose Over -resize 250x250 -background none \
        -gravity center -extent 256x256 "PNG32:game/effects/$1.png"
}
effect amber_trail 394x330+20+60
effect crescent_trail 400x330+420+60
effect lapis_trail 424x340+826+60
effect gold_impact 400x340+1260+60
effect shard_break 380x340+20+490
effect star_collect 380x340+840+490
effect tablet_collect 400x340+1240+490
cutout 7 '235,0 610,0 573,42 528,79 554,74 526,97 528,136 490,108 431,72 397,43 333,46' environments/sacred_ziggurat/chaos_rift -channel A -blur 0x12 +channel -trim +repage
# Subtract the near planes from the flattened source. These mattes are registered
# for a static view only. Moving the camera would require painting hidden areas.
for layer in gate river banner; do
    magick "$arena/distant_city.png" "$arena/$layer.png" -compose DstOut -composite \
        "PNG32:$arena/distant_city.png"
done
