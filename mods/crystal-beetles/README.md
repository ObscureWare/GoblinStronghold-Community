# Crystal Beetles 0.2.0

![Beetle walk cycle, states and resources](pack/assets/beetles.png)

A small cave colony creates a choice. Hunt a beetle for two shell fragments, or preserve the colony and collect one fragment after every third meal. Collect silk near nests. At the Jeweler, press two fragments and one bundle of silk into one piece of nacre. Inlay one hide-lined copper helmet to gain one armor percentage point and six quality points over the same base item.

## Update from 0.1.0

Use a full game and manager build with code manifest v2 support (tested with 0.5.360-dev). Start Docker for installation. Open GitHub Community, refresh and update Crystal Beetles. Restart the game. Keep backups of existing worlds. Package versions are part of save requirements.

This release keeps the same IDs and behavior. [Bindings](bindings.json) map three decisions to Colony and the chamber preference directly to Community.Habitat. If a local test mod still uses Community.Habitat 0.1.0, update that consumer too or use a separate profile.

## Try it

Open GitHub Community in Goblin Mod Manager or [download the signed archive](https://github.com/ObscureWare/GoblinStronghold-Community/releases/download/crystal-beetles-v0.2.0/crystal-beetles-0.2.0.gobmod). The manager recognizes the official publisher automatically. For independent verification the publisher key has this SHA-256 fingerprint.

```text
A16200B3BD06944C084D05DCE136331C378A2EF6EDF3FF34FCFBE99D2EA5DE73
```

Use the full game. Drop the reviewed archive into Goblin Mod Manager, restart the game and explore shallow caves on levels 1–8. Look for turquoise crystals and threads. The colony eats cave cover. Eggs are physical items. Collecting them affects the clutch. Initial silk deposits depend on open tiles. Occupied nests can grow up to three further batches, at least three days apart, provided the last batch is gone.

The mod depends on core only. The game supplies its existing copper helmet appearance and jewelry workshop. No extra download of the shared library is necessary. For experiments, start a separate world and keep the mod installed while playing that save.

## Build from this checkout

Use PowerShell 7.3+ and .NET 10 SDK. Run from the repository root.

```powershell
./mods/crystal-beetles/build.ps1 -WithSharingProbe
```

The script compiles optimized rules, runs checks and produces `artifacts/mods/crystal-beetles-0.2.0.gobmod`. The optional test fixture goes into `artifacts/tests`. The build needs neither game assemblies nor Docker. Installation needs the manager's Docker audit image. Use only source you have reviewed.

- [Programmer guide](../../docs/modding/README.md)
- [Species and nesting data](pack/content/animal-species.json)
- [VM entry points](src/Colony.cs) and [shared rules](../../libraries/Community.Habitat/Territory.cs)
- [Recipes](pack/content/crafting-recipes.json) and [equipment](pack/content/equipment.json)
- [Changes](CHANGELOG.md) and [license](pack/LICENSE.txt)

The sprite atlas is included. To regenerate it after changing the drawing code, run `node mods/crystal-beetles/art/draw.mjs` with Node.js 22.2+ from the root.
