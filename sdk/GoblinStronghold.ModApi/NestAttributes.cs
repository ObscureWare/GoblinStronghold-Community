using System;

[assembly: System.Reflection.AssemblyVersion("1.0.0.0")]

namespace GoblinStronghold.ModApi;

// Compile-time markers only. The auditor reads metadata without instantiating attributes.
/// <summary>int (int dx, int dy, int dz, int radius)</summary>
[AttributeUsage(AttributeTargets.Method, Inherited = false)]
public sealed class NestRoamAttribute : Attribute;

/// <summary>int (int enabled, int fertile, int female)</summary>
[AttributeUsage(AttributeTargets.Method, Inherited = false)]
public sealed class NestSeedAttribute : Attribute;

/// <summary>int (int fertile, int mature, int first)</summary>
[AttributeUsage(AttributeTargets.Method, Inherited = false)]
public sealed class NestBreedAttribute : Attribute;

/// <summary>int (int exits, int minimum)</summary>
[AttributeUsage(AttributeTargets.Method, Inherited = false)]
public sealed class NestChamberAttribute : Attribute;
