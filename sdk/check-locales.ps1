#requires -Version 7.3
param([Parameter(Mandatory)][string]$Source)
$ErrorActionPreference = 'Stop'
function Get-TranslationKeys([string]$Locale) {
    $folder = Join-Path $Source "localization/$Locale"
    foreach ($path in Get-ChildItem -LiteralPath $folder -Filter '*.json' -File) {
        $json = Get-Content -Raw -LiteralPath $path.FullName | ConvertFrom-Json -AsHashtable
        if ($json.locale -cne $Locale -or $json.section -cne $path.BaseName) {
            throw "Unexpected translation header in $($path.Name) ($Locale)."
        }
        foreach ($group in $json.subsections.GetEnumerator()) {
            foreach ($entry in $group.Value.GetEnumerator()) {
                if ([string]::IsNullOrWhiteSpace($entry.Value)) {
                    throw "Missing $Locale translation for $($entry.Key)."
                }
                Write-Output "$($path.BaseName)/$($group.Key)/$($entry.Key)"
            }
        }
    }
}
$english = @(Get-TranslationKeys 'en')
$polish = @(Get-TranslationKeys 'pl')
if (!$english.Count -or (Compare-Object $english $polish -CaseSensitive)) {
    throw 'English and Polish keys must match.'
}
Write-Output "Verified $($english.Count) translation keys per locale."
