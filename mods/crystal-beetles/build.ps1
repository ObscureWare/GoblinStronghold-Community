#requires -Version 7.3
[CmdletBinding()]
param([switch]$WithSharingProbe)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$output = Join-Path $root 'artifacts/mods'
$tests = Join-Path $PSScriptRoot 'tests/Checks.csproj'
& (Join-Path $root 'sdk/check-locales.ps1') -Source (Join-Path $PSScriptRoot 'pack')
dotnet build $tests -c Release -m:1 -nr:false --nologo
if ($LASTEXITCODE -ne 0) {
    throw 'Build failed.'
}
dotnet run --no-build -c Release --project $tests
if ($LASTEXITCODE -ne 0) {
    throw 'Rule checks failed.'
}
$bin = Join-Path $PSScriptRoot 'src/bin/Release/net10.0'
$shared = Join-Path $bin 'Community.Habitat.dll'
$entry = Join-Path $bin 'CrystalBeetles.Rules.dll'
$builder = Join-Path $root 'sdk/pack.ps1'
& $builder -Source (Join-Path $PSScriptRoot 'pack') -Output $output -Libraries @($entry,$shared) -Species 'crystal-beetles:beetle' -EntryAssembly 'CrystalBeetles.Rules'
if ($WithSharingProbe) {
    & $builder -Source (Join-Path $PSScriptRoot 'tests/sharing-probe') -Output (Join-Path $root 'artifacts/tests') -Libraries @($shared)
}
