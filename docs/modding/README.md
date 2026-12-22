# Writing a nesting mod

Build [Crystal Beetles](../../mods/crystal-beetles/README.md) first. Its source is self-contained in this repository. Read the scripts before running them. The .NET build and developer tests run as your operating system user. The manager audits the packaged DLLs separately.

## Follow one decision

1. The game proposes a position relative to a nest. The species in `content/animal-species.json` sets the territory radius to six tiles.
2. The archive's generated `code/manifest.json` binds that species to `CrystalBeetles.Rules`. Its public static class `NestV1` exports four functions. Parameters and results are Int32. Only a result of 1 accepts a proposal.
3. `Roam(dx, dy, dz, radius)` rejects changes of level and calls `Community.Habitat.Territory.InOctagon`. For radius six the largest absolute offset is six and the sum cannot exceed nine. (6, 3) is allowed, (6, 4) is outside.
4. `Chamber(exits, minimum)` prefers a sheltered floor tile. This is a preference. Terrain, space, visibility and animal admission remain game decisions.
5. `Seed(enabled, fertile, female)` and `Breed(fertile, mature, first)` accept only three true flags. The game controls seasons, timing and population limits.

Try changing the territory radius in the species file or adjusting the octagon in a separately named library. Update [the boundary tests](../../mods/crystal-beetles/tests/Program.cs). Give a published change a new version.

## Keep the VM contract small

Use static integer functions, comparisons, arithmetic, forward branches and direct calls. Only integer Math.Abs, Sign, Min, Max and Clamp are available from the platform. Avoid fields, loops, exceptions, reflection, pointers, I/O and allocations. Even an ordinary local variable may survive optimization and fail the IL audit. Split calculations into pure functions. The manager validates all assemblies, translates accepted code and prepares decision tables. Normal play needs no Docker or networking.

## Add a product

Follow the stable IDs through the files in [pack/content](../../mods/crystal-beetles/pack/content/).

- Define physical materials first. The egg and silk use Byproduct, the shell supports butchering, and nacre uses Crafting. A crafted material needs a producing recipe.
- Link the nest growth, meal and harvest outputs to these materials. Decorative trail markers have no inventory. The simulation owns physical stacks.
- Give the pressed material the Gem category so it can be used as an inlay. Its magic fields supply the bonuses. The upgraded helmet retains the original copper basis and hide lining.
- Link a single source equipment item and the inlay to an explicit output recipe. This lets the upgrade picker identify the source. Editing the core workbook is unnecessary.
- Map icons and sprite frames to atlas rectangles. Add matching keys under both localization directories. English is the fallback language.

## Check sharing

Build with `-WithSharingProbe`. Set `$manager` to the path of the CLI bundled with Goblin Mod Manager. Start Docker with Linux containers and prepare the pinned audit image from the manager README. Run these commands from the Community root.

```powershell
$mods = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString('N'))
& $manager install-local $mods ./artifacts/mods/crystal-beetles-0.1.0.gobmod
& $manager install-local $mods ./artifacts/tests/habitat-sharing-probe-0.1.0.gobmod
& $manager verify $mods
& $manager remove $mods habitat-sharing-probe
& $manager verify $mods
& $manager remove $mods crystal-beetles
```

Both entries must report the same Community.Habitat digest. The second archive adds two objects, its archive and VM image. Removing the probe must leave Crystal Beetles verifiable. The probe makes no gameplay changes. Never attach it to a public release.

## Start a project and release it

Use the [starter](../../templates/README.md). Keep your own assembly and package IDs stable. The [builder](../../sdk/README.md) generates the dependency manifest. Test the archive in a disposable profile and world. Check the game after saving and loading, including the upgrade menu. Review licensing and follow the [release naming rules](../../catalog/mods/README.md). When sealing a release, rename the sealed output to the canonical asset name in a separate staging directory. Retain the original signed bytes.

© 2026 Goblin Stronghold Community contributors. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
