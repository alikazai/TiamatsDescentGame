# Directory guide

Keep each scene, its PascalCase C# scripts, snake_case textures and resources
together under the feature that owns them. Promote code only after a second
consumer demonstrates a shared responsibility.

| Root | Boundary |
| --- | --- |
| game/ | Godot import root. All runtime references stay here. |
| backend/ | Future service planning only. |
| contracts/ | Reserved for agreed cross-process formats. |
| docs/ | design holds sources and register, architecture records choices, learning contains practical labs. |
| art_source/ | references preserves document art, studies keeps generated sheets separate from exports. |
| tools/ | Development-time asset processing. No runtime dependency. |
| tests/ | Future automated tests, especially plain C# rules. |

| Inside game/ | Responsibility |
| --- | --- |
| core/ | Entry scene, composition and lifetime wiring. |
| characters/shared/ | Reusable champion-only components once required. |
| characters/enkidu/, ishtar/, ninsuns_heir/, gilgamesh/ | Individual champion presentation, portraits and later feature data. |
| enemies/shared/ | Grounded demon common components. |
| enemies/basmu/, ugallu/, mushussu/ | Species visuals and eventually local behaviour. |
| objects/chaos_shard/ | Universal falling threat before manifestation. |
| objects/pickups/ | Both stars and the broken tablet reward. |
| environments/sacred_ziggurat/ | Arena planes and platform presentation. Keep future floor collision independent. |
| systems/ | Future run-wide rules spanning multiple features. |
| ui/ | Controls and presentation, including the static HUD study. |
| effects/ | Shared visual feedback independent of damage and reward rules. |
| audio/ | Shared sounds, music and mixing assets. |
| narrative/ | Future authored lines and inscriptions, separate from mechanics. |
| resources/ | Cross-feature authored data and Resource types only. |
| shared/ | Small reusable cross-feature code or scenes without domain ownership. |
| debug/ | Developer inspection scenes. Replace the startup preview before release. |
| addons/ | Reserved for explicitly justified editor extensions. Empty today. |

## Complete Phase 0 tree

Tracked and new non-ignored files. Git internals, local sandbox mounts and
generated caches are excluded. Empty reservations use .gitkeep.

```text
TiamatsDescentGame/
├── .editorconfig
├── .gitattributes
├── .gitignore
├── AGENTS.md
├── README.md
├── art_source/
│   ├── references/
│   │   ├── image1.png
│   │   ├── image2.png
│   │   ├── image3.png
│   │   ├── image4.png
│   │   ├── image5.png
│   │   ├── image6.png
│   │   ├── image7.png
│   │   └── image8.png
│   └── studies/
│       ├── champions.png
│       ├── demons.png
│       └── storm.png
├── backend/
│   └── README.md
├── contracts/
│   └── .gitkeep
├── docs/
│   ├── architecture/
│   │   ├── decisions.md
│   │   └── project_structure.md
│   ├── design/
│   │   ├── TiamatsDescent_ADD_v1.2.docx
│   │   ├── TiamatsDescent_ADD_v1.2.pdf
│   │   ├── TiamatsDescent_GDD_v1.1.docx
│   │   ├── TiamatsDescent_GDD_v1.1.pdf
│   │   ├── TiamatsDescent_Story_Bible.txt
│   │   ├── asset_register.md
│   │   └── phase_00_preview.png
│   └── learning/
│       └── phase_00_foundation.md
├── game/
│   ├── TiamatsDescent.csproj
│   ├── TiamatsDescent.sln
│   ├── addons/
│   │   └── .gitkeep
│   ├── audio/
│   │   └── .gitkeep
│   ├── characters/
│   │   ├── enkidu/
│   │   │   ├── enkidu.png
│   │   │   ├── enkidu.png.import
│   │   │   ├── portrait.png
│   │   │   └── portrait.png.import
│   │   ├── gilgamesh/
│   │   │   ├── gilgamesh.png
│   │   │   ├── gilgamesh.png.import
│   │   │   ├── portrait.png
│   │   │   └── portrait.png.import
│   │   ├── ishtar/
│   │   │   ├── ishtar.png
│   │   │   ├── ishtar.png.import
│   │   │   ├── portrait.png
│   │   │   └── portrait.png.import
│   │   ├── ninsuns_heir/
│   │   │   ├── ninsuns_heir.png
│   │   │   ├── ninsuns_heir.png.import
│   │   │   ├── portrait.png
│   │   │   └── portrait.png.import
│   │   └── shared/
│   │       └── .gitkeep
│   ├── core/
│   │   ├── Startup.cs
│   │   ├── Startup.cs.uid
│   │   └── startup.tscn
│   ├── debug/
│   │   └── asset_preview.tscn
│   ├── effects/
│   │   ├── amber_trail.png
│   │   ├── amber_trail.png.import
│   │   ├── crescent_trail.png
│   │   ├── crescent_trail.png.import
│   │   ├── gold_impact.png
│   │   ├── gold_impact.png.import
│   │   ├── lapis_trail.png
│   │   ├── lapis_trail.png.import
│   │   ├── shard_break.png
│   │   ├── shard_break.png.import
│   │   ├── star_collect.png
│   │   ├── star_collect.png.import
│   │   ├── tablet_collect.png
│   │   └── tablet_collect.png.import
│   ├── enemies/
│   │   ├── basmu/
│   │   │   ├── basmu.png
│   │   │   └── basmu.png.import
│   │   ├── mushussu/
│   │   │   ├── mushussu.png
│   │   │   └── mushussu.png.import
│   │   ├── shared/
│   │   │   └── .gitkeep
│   │   └── ugallu/
│   │       ├── ugallu.png
│   │       └── ugallu.png.import
│   ├── environments/
│   │   └── sacred_ziggurat/
│   │       ├── banner.png
│   │       ├── banner.png.import
│   │       ├── chaos_rift.png
│   │       ├── chaos_rift.png.import
│   │       ├── distant_city.png
│   │       ├── distant_city.png.import
│   │       ├── gate.png
│   │       ├── gate.png.import
│   │       ├── platform.png
│   │       ├── platform.png.import
│   │       ├── river.png
│   │       ├── river.png.import
│   │       ├── sacred_ziggurat.tscn
│   │       ├── storm.png
│   │       └── storm.png.import
│   ├── narrative/
│   │   └── .gitkeep
│   ├── objects/
│   │   ├── chaos_shard/
│   │   │   ├── chaos_shard.png
│   │   │   └── chaos_shard.png.import
│   │   └── pickups/
│   │       ├── anu_light_large.png
│   │       ├── anu_light_large.png.import
│   │       ├── anu_light_small.png
│   │       ├── anu_light_small.png.import
│   │       ├── tablet_shard.png
│   │       └── tablet_shard.png.import
│   ├── project.godot
│   ├── resources/
│   │   └── .gitkeep
│   ├── shared/
│   │   └── .gitkeep
│   ├── systems/
│   │   └── .gitkeep
│   └── ui/
│       └── hud_study.tscn
├── tests/
│   └── .gitkeep
└── tools/
    └── export_art.sh
```
