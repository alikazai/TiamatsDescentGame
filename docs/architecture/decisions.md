# Phase 0 decisions

## Runtime and ownership

The brief supersedes GDD §1's GDScript choice. The owner approved installed
Godot 4.7.2 stable .NET in place of 4.8. GodotTools.ProjectEditor generated
the project with Godot.NET.Sdk 4.7.2. Its default desktop target was net8.0.
Only the .NET 10 targeting pack and runtime are installed, so this desktop
project uses net10.0 and drops the generated Android condition. The .NET CLI
created the solution with configurations aligned to Godot. The SDK's optional
transitive framework downloads are disabled because this Arch installation
otherwise requests an absent ASP.NET targeting pack during offline restore.
Revisit targets and export templates when changing engine or platform.

Startup owns a packed preview, which instances the arena and HUD studies.
Closing the scene releases that tree. The artwork stays editable without
running a script. The ADD p.16 proposed asset tree is adapted to the requested
feature layout. The universal falling form lives in objects/chaos_shard,
separate from the three grounded species.

GDD §9 sketches a future manager, inheritance and a TileMap. No such nodes
are needed to display this study. Later, let the nearest common parent wire
signals between siblings. A pickup could announce collection while a plain
C# rule computes the result and the HUD renders the updated value. Keep
mutable per-run state out of shared Resource assets. Add an autoload only
when a real lifetime crosses scene boundaries.

## Design reconciliation

| Sources | Phase 0 interpretation and unresolved questions |
| --- | --- |
| Prior README, co-op mock-up vs GDD §§1, 5 and ADD p.4 | Solo PC MVP. Four models together allow comparison. Co-op and joint HUD wait for V2. |
| Story Bible S2/S9 vs GDD §§11, 13 | Zero means dawn. Use dawn/reset language for MVP. Health, death and ten-death secrets await V2 decisions. No substitution of completed runs. |
| Story colours and mock-up vs ADD pp.3–9 | Use crimson/gold for Ishtar, amber for Enkidu. Violet and muted growth remain story accents. Ugallu is bipedal. Written equipment takes precedence over generated details. |
| GDD §§3.5, 4, 10 | Two stars and a broken Tablet Shard only. Whole tablet, rare relics, Shekels, bosses and signatures are V2. The score table lists a five-kill bonus, while the roadmap defers streaks. Confirm before implementing score. Time bonus is zero at a normal finish. |
| GDD §§3.4, 9 | Space and W share jump. Clarify W for second jump and mouse for plunge. S and attack remain distinct inputs. Resolve landing detection before physics because shards must manifest on contact while ignoring solid world collision. |
| GDD §§6, 13 and ADD p.21 | Remaining time drives dawn. Elapsed time drives Rift escalation. Keep these independent when implemented. |
| Story Bible and GDD §§2, 7, 11 | Heir identity and naming remain open. Heir is the suggested first prototype. V2 finale, physical role of Tiamat, roster research and boss choices await design. |

## Project settings

1920 × 1080 canvas, 1280 × 720 initial window, Compatibility renderer and
canvas_items scaling. Godot omits default resizable, keep-aspect and linear
filter settings when saving. This preserves the frame with bars on wider
screens and smooths painted textures. The 100 px platform starts at y=980.
Its art has no physics geometry.

Input Map names are move_left (A), move_right (D), jump (Space/W),
slide (Shift), move_down (S) and divine_slash (J/left click). Directional
combinations and airborne context belong to a future controller.
GDD §9.3 layers in order from 1 through 6 are World, Champion, Chaos Shards,
Demons (Grounded), Divine Hitbox and Pickups. Names reserve channels only.
No masks, collisions or gameplay listeners exist.
