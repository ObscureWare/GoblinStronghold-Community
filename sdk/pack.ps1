#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Source,
    [Parameter(Mandatory)][string]$Output,
    [Parameter(Mandatory)][string[]]$Libraries,
    [string]$Species,
    [string]$EntryAssembly
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $Source).Path
$pack = Get-Content -Raw -LiteralPath (Join-Path $root 'manifest.json') | ConvertFrom-Json
if ($pack.id -notmatch '^[a-z0-9][a-z0-9._-]{0,127}$' -or $pack.version -notmatch '^\d+(\.\d+){1,3}$') {
    throw 'Expected a stable package ID and numeric release version.'
}
$entries = [System.Collections.Generic.SortedDictionary[string,byte[]]]::new([StringComparer]::Ordinal)
$catalog = [ordered]@{Version = 1; Libraries = @()}
foreach ($dll in $Libraries) {
    $metadata = [Reflection.AssemblyName]::GetAssemblyName($dll)
    $bytes = [IO.File]::ReadAllBytes($dll)
    $entries.Add("code/$($metadata.Name).dll", $bytes)
    $catalog.Libraries += [ordered]@{
        Name = $metadata.Name
        Version = $metadata.Version.ToString()
        Sha256 = [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($bytes))
    }
}
if ($EntryAssembly -or $Species) {
    if (!$entries.ContainsKey("code/$EntryAssembly.dll") -or !$Species.StartsWith("$($pack.id):")) {
        throw 'Invalid NestV1 binding.'
    }
    $catalog.Species = $Species
    $catalog.EntryAssembly = $EntryAssembly
}
$entries.Add('code/manifest.json', [Text.Encoding]::UTF8.GetBytes(($catalog | ConvertTo-Json -Depth 5 -Compress)))
foreach ($item in Get-ChildItem -LiteralPath $root -Recurse -File) {
    $name = [IO.Path]::GetRelativePath($root, $item.FullName).Replace('\','/')
    if ($name.StartsWith('code/') -or $item.Extension -notin '.md','.txt','.json','.png','.langpack','.xlsx','.wav','.ogg','.mp3') {
        throw "Unexpected pack file $name."
    }
    $entries.Add($name, [IO.File]::ReadAllBytes($item.FullName))
}
$folder = [IO.Directory]::CreateDirectory($Output)
$file = Join-Path $folder.FullName "$($pack.id)-$($pack.version).gobmod"
$stream = [IO.MemoryStream]::new()
try {
    $zip = [IO.Compression.ZipArchive]::new($stream, 'Create', $true)
    try {
        foreach ($pair in $entries.GetEnumerator()) {
            $entry = $zip.CreateEntry($pair.Key)
            $entry.LastWriteTime = [DateTimeOffset]::new(1980,1,1,0,0,0,[TimeSpan]::Zero)
            $destination = $entry.Open()
            try {
                $destination.Write($pair.Value,0,$pair.Value.Length)
            } finally {
                $destination.Dispose()
            }
        }
    } finally {
        $zip.Dispose()
    }
    [IO.File]::WriteAllBytes($file, $stream.ToArray())
} finally {
    $stream.Dispose()
}
Write-Output $file
