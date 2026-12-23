# Community packaging SDK

[pack.ps1](pack.ps1) accepts a reviewed data directory, output directory and explicit paths to the built DLLs. It writes one archive with a stable entry order and fixed timestamps. The package version comes from the game manifest. Assembly names, versions and hashes come from the supplied binaries.

For v2 packages, supply -BindingsFile with a JSON array of mappings as in [Crystal Beetles](../mods/crystal-beetles/bindings.json). Use one entry per owned nesting species, up to 16. Leave individual decisions out to use the native game rules. Mod Manager checks the actual exported contracts and species when installing.

Reference [GoblinStronghold.ModApi](GoblinStronghold.ModApi/NestAttributes.cs) at build time. Its assembly version is 1.0.0.0. Do not pack the SDK DLL. The archive includes every mod dependency, including shared libraries. For legacy v1 packages supply Species and EntryAssembly together. The library-only sharing probe omits both. The script does not invoke Docker, sign releases or install them. Use the manager to perform admission checks.

See the [build example](../mods/crystal-beetles/build.ps1) and [programmer guide](../docs/modding/README.md). The script is distributed under [MIT](LICENSE.txt).
