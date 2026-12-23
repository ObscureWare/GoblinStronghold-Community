using Community.Habitat;
using GoblinStronghold.ModApi;

namespace CrystalBeetles.Rules;

public static class Colony
{
    [NestRoam]
    public static int CanReach(int dx, int dy, int dz, int radius) =>
        dz == 0 ? Territory.InOctagon(dx, dy, radius) : 0;

    [NestSeed]
    public static int SeedClutch(int enabled, int fertile, int female) =>
        enabled & fertile & female;

    // A founding female can establish a colony without a mate once.
    [NestBreed]
    public static int FoundColony(int fertile, int mature, int first) =>
        fertile & mature & first;
}
