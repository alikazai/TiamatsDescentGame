# Art register • Phase 0

[720p engine capture](phase_00_preview.png) · ADD v1.2 pp. 3–21 · GDD v1.1 §§2, 3, 6, 8

## Approved direction and provenance

The original documents remain unchanged here. art_source/references contains
byte-exact PNGs from the ADD DOCX word/media directory. All six GDD images
match members of this set. The sheets establish art direction only.

| ADD filename | Content | Use |
| --- | --- | --- |
| image1.png | Revised champion lineup | Model reference |
| image2.png | Four-player arena | Composition only, illustrative scale and HUD |
| image3.png | MVP demons | Model reference |
| image4.png, image5.png | Expanded roster, bosses | V2 reference only |
| image6.png | Threat and rewards | Top row used, lower relics deferred |
| image7.png | Storm-lit Sacred Ziggurat | Layer studies |
| image8.png | Combat and reward effects | Static samples |

User-supplied project material. The documents credit Ali Kazai. No separate
art licence or distribution grant was supplied. Confirm chain of rights before
publishing. The three PNGs in art_source/studies were generated with OpenAI
image generation for this project. champions and demons used the respective
lineups as references. storm used a text description. Retain generation
provenance and review applicable service terms and source rights before release.
No commercial game assets or downloaded asset packs were used.

## Temporary revision 0 • 29 runtime PNGs

From the root, `bash tools/export_art.sh` with ImageMagick 7 regenerates the
PNGs in place. Review diffs before retaining changes. The script records crop
bounds, mattes, scales and registration. Scene transforms are in the preview
and arena. All frames are static, with no FPS, looping or hit events.
All isolated exports are RGBA. No production sprites have been approved.

### Champion profiles

Each game/characters/<id>/ contains <id>.png and portrait.png. The latter is
a 192 px head study cropped from the same generated sheet. All bodies use
512 px cells, a (256,430) foot pivot and scale 0.45. With a centered Sprite2D
the local offset is (0,-174). Right-facing silhouettes follow ADD pp.5–8.

| ID | Approx. height | Palette and identifying features |
| --- | --- | --- |
| enkidu | 151 px | Amber, earthy brown, bronze, ivory. Low broad pelt, claw gauntlets, two curved cedar blades. |
| ishtar | 170 px | Crimson, ivory, gold. Star crown, swept cape, lion shoulders and twin crescents. |
| ninsuns_heir | 165 px | Lapis blue, ivory, gold. Layered robe, shoulder tablet, paired inscribed steel. Reference appearance leaves identity open. |
| gilgamesh | 189 px | Gold, charcoal, ivory. Spired crown, heavy gauntlet blades and rear cedar shield. |

### Other studies

| Runtime location under game/ | Inventory | Source and limits |
| --- | --- | --- |
| enemies/<id>/ | basmu, ugallu, mushussu | Generated demons, same pivot, left-facing. Low jade coil, two-legged lion, copper dragon-serpent. |
| objects/chaos_shard/ | chaos_shard | image6, universal violet hazard. |
| objects/pickups/ | anu_light_small, anu_light_large, tablet_shard | image6. Two eight-point stars and one broken lapis fragment exhaust MVP pickups. All four object cells are 256 px, centred. |
| environments/sacred_ziggurat/ | storm, chaos_rift, distant_city, river, gate, banner, platform | Generated sky and image7 mattes. Canvas plates 1920 × 1080, Rift cropped, surface 1920 × 100. Atmosphere uses independent static ember polygons. Hidden scenery behind cutouts needs painting before moving layers. |
| effects/ | amber_trail, crescent_trail, lapis_trail, gold_impact, shard_break, star_collect, tablet_collect | image8 keyed samples. 256 px centred, normal alpha. Gilgamesh uses the heavy impact study. |
| ui/hud_study.tscn | Live labels, XP strip, Rite, timer and score | Original Godot controls, illustrative values only. Portraits are displayed separately in the preview. |

## Missing and in review

- Inspected 720p and 1080p stills. Basmu and the tablet fragment lose contrast
  against similarly valued surroundings in grayscale. Review local edging and
  contrast before approval. Check keyed effect fringes, clipped weapon tips and
  the sky seam at the Rift. The temporary round shield must become Gilgamesh's
  tower shield. Verify his brand, Enkidu's claws and all blade mounts.
- Missing layered masters, locked turnarounds, final portraits, prop sheets,
  approved scale and pivots, animated frames, tells, clean isolated glows,
  manifestation, impact variants, dawn blend, smoke, inscriptions and audio.
  HUD ornament, boon icons, Chronicle and results assets remain future MVP work.
- Repeat ADD p.21 tests in motion, under colour-vision simulations, without
  effects, at peak density and across lighting extremes once available.
- V2 relics, extra monsters, bosses, co-op, signatures, Vault and finale art
  remain outside the playable scope. No V2 runtime exports were added.
