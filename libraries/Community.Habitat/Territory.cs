using GoblinStronghold.ModApi;

namespace Community.Habitat;

public static class Territory
{
    // Bounded offsets from the nest, in tiles. Leave the corners of the square out.
    public static int InOctagon(int dx, int dy, int radius)
    {
        return CheckBounds(System.Math.Abs(dx), System.Math.Abs(dy), radius);
    }

    private static int CheckBounds(int x, int y, int radius)
    {
        return x <= radius && y <= radius && x + y <= radius + (radius >> 1) ? 1 : 0;
    }

    [NestChamber]
    public static int Sheltered(int exits, int minimum)
    {
        return exits >= minimum && exits <= 3 ? 1 : 0;
    }
}
