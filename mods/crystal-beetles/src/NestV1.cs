using Community.Habitat;

public static class NestV1
{
    public static int Roam(int dx, int dy, int dz, int radius)
    {
        return dz == 0 ? Territory.InOctagon(dx, dy, radius) : 0;
    }

    public static int Chamber(int exits, int minimum) => Territory.Sheltered(exits, minimum);

    public static int Seed(int enabled, int fertile, int female) => enabled & fertile & female;

    // A founding female can establish a colony without a mate once.
    public static int Breed(int fertile, int mature, int first) => fertile & mature & first;
}
