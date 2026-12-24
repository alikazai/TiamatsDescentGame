# Tiamat's Descent

Marduk built the world on a corpse. Tonight it moves.

Four champions face a recurring night above Babylon. The planned offline solo MVP
asks one champion to intercept falling Chaos Shards before they become demons
and hold the Sacred Ziggurat until dawn. Local co-op belongs to V2.

**Phase 0** is a static art inspection scene and a C# startup check. All HUD
values are samples. There are no controls or gameplay yet.

![Development preview of champions, enemies and effects at 720p](docs/design/phase_00_preview.png)

## Start here

Use Godot **4.7.2 .NET** and .NET SDK 10. From the repository root on this Arch machine run

```sh
godot-mono --headless --path game --import
dotnet restore game/TiamatsDescent.sln
dotnet build game/TiamatsDescent.sln --no-restore
godot-mono --editor --path game
```

Press F5. Other installations may name the .NET executable differently.
Check that its version contains `mono`. See the [learning guide](docs/learning/phase_00_foundation.md)
for offline package setup, debugging and validation.

- [Repository tree and boundaries](docs/architecture/project_structure.md)
- [Decisions and source conflicts](docs/architecture/decisions.md)
- [Art inventory and review status](docs/design/asset_register.md)
- [Design sources](docs/design/) include the GDD v1.1, ADD v1.2 and Story Bible. They contain spoilers.

## Asset history

Keep the current PNGs and documents in ordinary Git. Before large layered
masters, frame sequences or audio start changing frequently, agree on storage
and bandwidth with collaborators. Set up Git LFS on every workstation and CI
before tracking selected patterns such as `art_source/**/*.kra` and
`art_source/**/*.psd`. Review the attribute diff and verify a fresh clone can
fetch the originals. History migration requires separate approval.
