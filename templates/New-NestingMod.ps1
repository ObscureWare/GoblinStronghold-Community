#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidatePattern('^[a-z][a-z0-9-]{2,60}$', Options='None')][string]$Id,
    [Parameter(Mandatory)][ValidatePattern('^[A-Za-z][A-Za-z0-9]{2,60}$')][string]$Assembly
)
$ErrorActionPreference = 'Stop'
if ($Id -in 'core','game-core','demo-core','habitat-sharing-probe' -or $Assembly -eq 'CrystalBeetles') {
    throw 'Choose a unique mod and assembly name.'
}
$root = Split-Path $PSScriptRoot -Parent
$source = Join-Path $root 'mods/crystal-beetles'
$target = Join-Path $root "mods/$Id"
New-Item -ItemType Directory -Path $target -ErrorAction Stop | Out-Null
foreach ($file in Get-ChildItem -LiteralPath $source -File -Recurse) {
    $relative = [IO.Path]::GetRelativePath($source, $file.FullName).Replace('\','/')
    if ($relative -match '(^|/)(bin|obj|\.git)/' -or $file.Extension -notin '.md','.txt','.mjs','.json','.png','.cs','.csproj','.ps1') {
        continue
    }
    $output = Join-Path $target ($relative.Replace('CrystalBeetles.Rules', "$Assembly.Rules"))
    [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($output)) | Out-Null
    if ($file.Extension -eq '.png' -or $file.Name -eq 'LICENSE.txt') {
        [IO.File]::Copy($file.FullName, $output)
        continue
    }
    $text = [IO.File]::ReadAllText($file.FullName)
    $text = $text.Replace('CrystalBeetles.Rules', "$Assembly.Rules").Replace('crystal-beetles', $Id)
    $text = $text.Replace('Crystal Beetles', $Assembly)
    [IO.File]::WriteAllText($output, $text)
}
Write-Output $target
