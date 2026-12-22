# GoblinStronghold Community

Community hub for Goblin Stronghold: editor releases, maps, mods, documentation and bug reports.

Start with [Crystal Beetles](mods/crystal-beetles/README.md), a complete example with source, artwork, translations and an independent build. See the [programmer guide](docs/modding/README.md).
English and Polish reports are welcome. Zgłoszenia po polsku są mile widziane.

- Download published tools and official packs from the repository's **Releases** tab. Choose the named release asset, not GitHub's source-code archive.
- Report reproducible bugs through **Issues** after reading [reporting guidelines](CONTRIBUTING.md).
- Use **Discussions** for questions, ideas and showcasing community creations (once enabled).
- Browse [maps](catalog/maps/README.md), [mods](catalog/mods/README.md) and [asset packs](catalog/assets/README.md).

This public repository does not contain the game's private source code. A listing is not an endorsement or a promise of compatibility. Each package declares its author, license, dependencies and tested game versions.

## Layout

```text
.github/ISSUE_TEMPLATE/   Game, editor and package issue forms
catalog/maps/            Published map listings
catalog/mods/            Published mod listings, including future map collections
catalog/assets/          Published asset-pack listings
examples/                Unpublished catalog entry examples
mods/                    Maintained open-source mod projects
libraries/               Reusable code for the mod VM
templates/               Starter project generator
sdk/                     Package builder
tools/                   Standalone developer tools
docs/                    Catalog, release and moderation procedures
```

Keep archives in Releases, outside Git history. The desktop manager reads [public release assets](catalog/mods/README.md) directly. Catalog listings document ownership and compatibility. A source tree alone does not appear in the manager.

Maintainers: see [initial setup](docs/SETUP.md), [editor publishing](docs/PUBLISHING_EDITOR.md), [triage](docs/TRIAGE.md) and [licensing](LICENSES.md).

## Translation tools

[transkit-tool CLI](tools/transkit-tool/README.md) provides versioned EN/translation packages, XLSX and JSON transkits, migration and validation. See the [localization roadmap](docs/transkit-roadmap.md). This is an independent tool; game/editor integration is planned separately.

[English source packs](docs/english-source-packs.md): independent game UI, editor UI and shared Core baselines.
