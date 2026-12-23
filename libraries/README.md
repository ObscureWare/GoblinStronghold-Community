# Community libraries

[Community.Habitat](Community.Habitat/Territory.cs) 0.2.0 provides two pure integer decisions for nesting mods. InOctagon bounds a movement target by both axis distance and the sum of absolute offsets. Sheltered exports the [NestChamber] decision and accepts chambers with at least the requested exit count and at most three exits.

The library does not grant capabilities. Each mod ships the full dependency closure. Keep the assembly name, version and bytes identical across consumers. Publish one canonical build of a shared dependency for a release set. SDK differences can change DLL bytes even with the same code. The manager rejects conflicts for the same assembly name.

Use a separate assembly name for an incompatible line that must coexist. Do not copy the source into a consumer or sign the DLL. Seal the complete archive. See [the sharing probe](../docs/modding/README.md#check-sharing).
