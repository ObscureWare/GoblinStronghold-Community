# Community packaging SDK

[pack.ps1](pack.ps1) accepts a reviewed data directory, output directory and explicit paths to the built DLLs. It writes one archive with a stable entry order and fixed timestamps. The package version comes from the game manifest. Assembly names, versions and hashes come from the supplied binaries.

For a species package, supply Species and EntryAssembly together. The library-only sharing probe omits both. The script does not invoke Docker, sign releases or install them. Use the manager to perform admission checks.

See the [build example](../mods/crystal-beetles/build.ps1) and [programmer guide](../docs/modding/README.md). The script is distributed under [MIT](LICENSE.txt).
