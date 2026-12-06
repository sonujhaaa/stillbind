<#
.SYNOPSIS
  Publishes Stillbind release artifacts to this repository's GitHub Releases.

.DESCRIPTION
  Builds nothing. Takes an artifacts directory produced by the private
  Stillbind repo's packager (tools/package_windows.ps1 / package_msix.ps1),
  which emits Stillbind-v<Version>-windows-x64.exe (+ .sha256),
  Stillbind-v<Version>-windows-x64.zip (+ .sha256), and optionally
  Stillbind-v<Version>.0-windows-x64.msix (+ .sha256), and uploads them to
  the v<Version> release in sonujhaaa/stillbind.

  The release is created as a DRAFT so the gates in the private repo's
  ship.md can be reviewed before it becomes the public "latest".

  Requires: GitHub CLI (gh) authenticated as a repo maintainer.

.EXAMPLE
  pwsh -File tools/publish-release.ps1 -Version 1.0.0 -ArtifactsDir C:\path\to\Stillbind\dist

.EXAMPLE
  pwsh -File tools/publish-release.ps1 -Version 1.0.0 -ArtifactsDir .\dist -NotesFile .\release-notes.md
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Version,

    [Parameter(Mandatory = $true)]
    [string]$ArtifactsDir,

    [string]$NotesFile,

    [string]$Repo = "sonujhaaa/stillbind"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) not found. Install: winget install GitHub.cli ; then: gh auth login"
}
if (-not (Test-Path -LiteralPath $ArtifactsDir)) {
    throw "ArtifactsDir not found: $ArtifactsDir"
}

$patterns = @("*.exe", "*.exe.sha256", "*.zip", "*.zip.sha256", "*.msix", "*.msix.sha256")
$files = foreach ($p in $patterns) {
    Get-ChildItem -LiteralPath $ArtifactsDir -Recurse -File -Filter $p -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -like "Stillbind-*" }
}
$files = $files | Sort-Object FullName -Unique
if (-not $files) {
    throw "No Stillbind-*.exe / *.zip / *.msix artifacts found under $ArtifactsDir"
}
Write-Host "Artifacts to publish:"
$files | ForEach-Object { Write-Host "  $($_.FullName) ($([math]::Round($_.Length / 1MB, 2)) MB)" }

# Build-info provenance file, when the packager produced one nearby.
$buildInfo = Get-ChildItem -LiteralPath $ArtifactsDir -Recurse -File -Filter "BUILD-INFO.txt" -ErrorAction SilentlyContinue |
    Select-Object -First 1
$upload = @($files.FullName)
if ($buildInfo) { $upload += $buildInfo.FullName }

$tag = "v$Version"
$notesArgs = @()
if ($NotesFile -and (Test-Path -LiteralPath $NotesFile)) {
    $notesArgs = @("--notes-file", $NotesFile)
} else {
    $notesArgs = @("--notes", "Stillbind $Version`n`nWindows x64. Executable (.exe) and portable ZIP with SHA-256 checksums.`nDownloads are not code-signed yet (SmartScreen may warn); Microsoft Store builds are signed by Microsoft.")
}

$exists = gh release view $tag --repo $Repo 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "Release $tag exists - uploading/clobbering assets..."
    gh release upload $tag @upload --repo $Repo --clobber
    if ($LASTEXITCODE -ne 0) { throw "gh release upload failed" }
} else {
    Write-Host "Creating DRAFT release $tag in $Repo ..."
    gh release create $tag @upload --repo $Repo --title "Stillbind $Version" --draft --prerelease @notesArgs
    if ($LASTEXITCODE -ne 0) { throw "gh release create failed" }
}

Write-Host ""
Write-Host "Done. Review the draft, add final notes, then publish:"
Write-Host "  gh release edit $tag --repo $Repo --draft=false --prerelease=false"
Write-Host "  https://github.com/$Repo/releases"
Write-Host ""
Write-Host "Website links: while this release is a prerelease, index.html must link"
Write-Host "this tag directly (releases/latest skips prereleases). After the first"
Write-Host "STABLE (non-prerelease) release, switch index.html download links to:"
Write-Host "  https://github.com/$Repo/releases/latest/download/Stillbind-v<Version>-windows-x64.exe"
Write-Host "  https://github.com/$Repo/releases/latest/download/Stillbind-v<Version>-windows-x64.zip"
