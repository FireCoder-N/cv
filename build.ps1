# Builds out.pdf from cv.html using headless Microsoft Edge.
# Usage (from this folder):  .\build.ps1
# If scripts are blocked:     powershell -ExecutionPolicy Bypass -File .\build.ps1

$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$edge = @(
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $edge) { throw "Microsoft Edge not found." }

$out = Join-Path $here 'out.pdf'
$url = 'file:///' + ((Join-Path $here 'cv.html') -replace '\\', '/')

Start-Process -Wait -FilePath $edge -ArgumentList @(
    '--headless=new', '--disable-gpu', '--no-pdf-header-footer',
    '--allow-file-access-from-files',
    "--user-data-dir=$here\edgeprof",
    "--print-to-pdf=$out",
    $url
)

# Rough page count check (counts /Type /Page objects)
$pages = ([regex]::Matches([IO.File]::ReadAllText($out, [Text.Encoding]::GetEncoding(28591)), '/Type\s*/Page[^s]')).Count
Write-Host "Built $out ($pages page(s))"
if ($pages -gt 1) { Write-Warning "CV spilled onto more than one page - trim text or spacing." }
