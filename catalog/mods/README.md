# Mods

- [Crystal Beetles 0.2.0](https://github.com/ObscureWare/GoblinStronghold-Community/releases/tag/crystal-beetles-v0.2.0) · [listing](crystal-beetles/0.2.0.json) · [source and build instructions](../../mods/crystal-beetles/README.md)
- [Crystal Beetles 0.1.0](https://github.com/ObscureWare/GoblinStronghold-Community/releases/tag/crystal-beetles-v0.1.0) · [listing](crystal-beetles/0.1.0.json) · [original source](https://github.com/ObscureWare/GoblinStronghold-Community/tree/crystal-beetles-v0.1.0/mods/crystal-beetles)

Add `<stable-id>/<version>.json` following [the catalog contract](../../docs/CATALOG.md) and [mod example](../../examples/mod-entry.json).

## Publishing for Goblin Mod Manager

Attach the reviewed archive to a public, stable GitHub Release in this
repository. The desktop manager reads release assets directly. The JSON
listing above remains documentation.

- Use the exact game manifest ID and version in the asset name, for
  example `deep-basilisks-1.2.0.gobmod`. The manager also accepts
  `.goblang` and `.gobpack`. Use two to four numeric version components.
- For a single package, `deep-basilisks.gobmod` with release tag
  `deep-basilisks-v1.2.0` or `v1.2.0` also works.
- Upload the final archive without a wrapper ZIP. Check that GitHub reports
  its size and SHA-256 digest. Publish each version once and keep it immutable.
- For sealed archives, share the publisher key fingerprint independently
  and keep the same signing key for updates.

The manager skips drafts and prereleases. It shows the newest stable
release for each package and checks the downloaded manifest before install.

Map collections are a planned use case. Listing a collection here does not implement in-game discovery or automatic installation.
