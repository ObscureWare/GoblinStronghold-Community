using System;

for (int x = -7; x <= 7; x++)
{
    for (int y = -7; y <= 7; y++)
    {
        var inside = Math.Max(Math.Abs(x), Math.Abs(y)) <= 6 && Math.Abs(x) + Math.Abs(y) <= 9;
        if (NestV1.Roam(x, y, 0, 6) != (inside ? 1 : 0) || NestV1.Roam(x, y, 1, 6) != 0)
        {
            throw new Exception($"Invalid territory at ({x}, {y}).");
        }
    }
}
for (int exits = 0; exits <= 8; exits++)
{
    if (NestV1.Chamber(exits, 2) != (exits is 2 or 3 ? 1 : 0))
    {
        throw new Exception("Invalid nest preference.");
    }
}
for (int flags = 0; flags < 8; flags++)
{
    int a = flags & 1;
    int b = (flags >> 1) & 1;
    int c = flags >> 2;
    int expected = flags == 7 ? 1 : 0;
    if (NestV1.Seed(a, b, c) != expected || NestV1.Breed(a, b, c) != expected)
    {
        throw new Exception("Invalid clutch rule.");
    }
}
Console.WriteLine("Crystal Beetles rule checks passed.");
