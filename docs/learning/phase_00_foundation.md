# Phase 0 lab

## Follow the startup path

Godot treats the directory containing project.godot as `res://`. It scans this
directory and imports source assets. The repository above it can hold working
art and documentation without making them game resources. A PNG remains
editable. Its .import sidecar specifies how to rebuild the texture in .godot/.
Keep sidecars and script .uid files in Git. Move resources through the
FileSystem dock so the editor can repair references.

Think of a scene as a saved tree of objects with editable properties.
A PackedScene is the reusable template. Each instance has its own nodes.
A Node2D gives its children a coordinate system. A Sprite2D draws a texture.
A Label lays out live text. The same texture Resource can be shared by
several sprites. Changing one sprite's position affects only that instance.

Open core/startup.tscn. Its root has Startup.cs attached. Godot runs the
compiled script when it creates that node. The partial class allows Godot's
source generators to supply interop code. Children become ready before their
parent, so _Ready can inspect the assembled viewport. The preview itself
needs no script. F6 on debug/asset_preview.tscn bypasses Startup entirely.

In a web service a request often creates a short-lived scope. Here a scene
can persist over thousands of frames. The engine owns the loop. _Process
receives variable frame intervals and _PhysicsProcess runs on fixed ticks.
Neither is necessary for static content. A parent can call a known child
directly. A child can emit a signal about something that happened without
knowing who will respond. Signals are local notifications with ordinary
in-process lifetimes. Keep independent calculations in plain C# so tests
need no scene tree. Use Resources for editor-authored configuration.
See [directory boundaries](../architecture/project_structure.md).

## Build, run and debug

Use Godot 4.7.2 stable **.NET** and the .NET 10 SDK. Install the matching
.NET editor distribution and SDK if missing. On this Arch host the binaries
are godot-mono and dotnet. The plain godot binary lacks C# support.
The editor includes the Godot SDK packages. An SDK is required to compile.

Run from the repository root. The following checks passed on Linux during Phase 0.

```sh
godot-mono --version
dotnet --version
dotnet --list-runtimes
godot-mono --headless --path game --import
dotnet restore game/TiamatsDescent.sln --force
dotnet build game/TiamatsDescent.sln --no-restore
godot-mono --headless --path game --quit-after 3
godot-mono --headless --path game --scene res://debug/asset_preview.tscn --quit-after 3
git diff --check
git check-ignore game/.godot/editor/filesystem_cache10 game/bin/Debug/output.dll .env game/export_credentials.cfg
```

For a disconnected first build, make the bundled nupkgs directory visible
to the NuGet SDK resolver before restore. Check `dotnet nuget list source`.
If absent, register it once in your own user configuration. This machine's path is

```sh
dotnet nuget add source /usr/lib/godot-mono/GodotSharp/Tools/nupkgs --name GodotLocal
```

Validation used an isolated HOME under /tmp/tdhome with this directory as
the sole source in ~/.nuget/NuGet/NuGet.Config and writable temporary XDG
directories. The sandbox blocked NuGet network access, editor settings writes
and the local IDE socket. The final editor runs used normal socket access.
No permanent user NuGet config change or runtime roll-forward setting was needed.
A normal first restore can also use an already configured NuGet source.

1. Import game/project.godot in the .NET project manager or run
   `godot-mono --editor --path game`. Allow import to finish. Build with the
   hammer icon or the CLI commands above.
2. Press F5. Output should include the runtime version and (1920, 1080).
   F8 stops. Use the Remote scene tree while running to inspect instances.
   Inspect Project Settings → Display → Window, Input Map and Layer Names.
3. Open game/TiamatsDescent.sln in a C# IDE. For a managed breakpoint in
   _Ready, launch godot-mono from the debugger with arguments
   `--path game` and repository root as working directory. Attaching after
   startup misses this callback. Rebuild after editing C#.
4. Open debug/asset_preview.tscn and use F6. Toggle Effects and Portraits in
   the editor. Open the nested arena to inspect layers and PlatformSurface.
   Resize the window and look for stretching or cropped feet.

## Recorded evidence

Godot 4.7.2 stable mono, SDK 10.0.114, runtime 10.0.14. Restore and Debug
build succeeded with zero warnings or errors. Both headless runs exited
cleanly. The main scene printed the expected logical viewport. Import produced
29 texture sidecars. A path scan checked all 33 distinct scene dependencies,
the main scene and imported cache paths. Git ignored all four probes and kept
the source metadata visible. The project has no service, HTTP client, backend
reference or additional PackageReference. Runtime smoke tests ran with
network access restricted.

`godot-mono --editor --path game --quit-after 60` opened the graphical
editor. NVIDIA GLX initialisation failed and Intel Mesa OpenGL Compatibility
worked. `godot-mono --path game --resolution 1920x1080 --write-movie /tmp/tdfinal.png --quit-after 2`
captured the configured 720p window. Repeating with a temporary copy at
`--path /tmp/td1080` without the two window overrides produced true 1080p.
Reviewed both stills and a grayscale reduction. No export, other OS, managed
breakpoint or animation checks were performed.

## Exercise before Phase 1

Select Lineup/ninsuns_heir in the preview. Predict the result of changing
uniform scale from 0.45 to 0.55. Use F6 and check the feet at y=980.
Now temporarily zero the Sprite2D offset. Explain the shift using half the
512 px cell height and the 430 px anchor. Undo both edits. Trace the texture
back to its PNG and import settings. Before moving on, explain why this
changed neither collision geometry nor any other champion.
