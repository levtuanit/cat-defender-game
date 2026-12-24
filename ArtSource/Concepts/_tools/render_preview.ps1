# Render concept SVG -> PNG preview bang Edge headless (khong can cai them tool).
# Edge headless tren may nay tra ve viewport nho hon --window-size, nen script render o cua so lon
# roi crop ve dung kich thuoc dich.
# Cach dung:
#   powershell -NoProfile -ExecutionPolicy Bypass -File render_preview.ps1
#   powershell -NoProfile -ExecutionPolicy Bypass -File render_preview.ps1 -Only cat_fire
param(
    [string]$Only = '',
    [int]$Size = 640,
    [string]$Background = 'E7DDC6'
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$conceptDir = Split-Path -Parent $PSScriptRoot
$outDir = Join-Path $conceptDir 'preview'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$edge = @(
    'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe',
    'C:\Program Files\Microsoft\Edge\Application\msedge.exe',
    'C:\Program Files\Google\Chrome\Application\chrome.exe'
) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $edge) { throw 'Khong tim thay Edge/Chrome de render SVG.' }

function Take-Shot {
    param([string]$Url, [string]$Png, [int]$W, [int]$H)
    $name = [System.IO.Path]::GetFileNameWithoutExtension($Png)
    $raw = Join-Path $env:TEMP ('concept_raw_' + $name + '.png')
    if (Test-Path -LiteralPath $raw) { Remove-Item -LiteralPath $raw -Force }
    if (Test-Path -LiteralPath $Png) { Remove-Item -LiteralPath $Png -Force }
    $profile = Join-Path $env:TEMP ('edge_concept_' + $name)
    $a = @(
        '--headless=new', '--disable-gpu', '--hide-scrollbars', '--no-first-run',
        '--force-device-scale-factor=1',
        "--user-data-dir=$profile",
        "--default-background-color=$Background",
        "--window-size=$($W + 400),$($H + 400)",
        "--screenshot=$raw",
        $Url
    )
    Start-Process -FilePath $edge -ArgumentList $a -Wait -WindowStyle Hidden
    if (-not (Test-Path -LiteralPath $raw)) { return $false }
    $img = [System.Drawing.Image]::FromFile($raw)
    $bmp = New-Object System.Drawing.Bitmap $W, $H
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $src = New-Object System.Drawing.Rectangle 0, 0, $W, $H
    $dst = New-Object System.Drawing.Rectangle 0, 0, $W, $H
    $g.DrawImage($img, $dst, $src, [System.Drawing.GraphicsUnit]::Pixel)
    $g.Dispose(); $img.Dispose()
    $bmp.Save($Png, [System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
    Remove-Item -LiteralPath $raw -Force -ErrorAction SilentlyContinue
    return $true
}

$log = @()
$svgs = Get-ChildItem -LiteralPath $conceptDir -Filter '*.svg' -File | Sort-Object Name
if ($Only) { $svgs = $svgs | Where-Object { $_.BaseName -like "*$Only*" } }

foreach ($svg in $svgs) {
    $png = Join-Path $outDir ($svg.BaseName + '.png')
    $url = 'file:///' + ($svg.FullName -replace '\\', '/')
    if (Take-Shot -Url $url -Png $png -W $Size -H $Size) { $log += "OK   $($svg.Name)" }
    else { $log += "FAIL $($svg.Name)" }
}

$sheet = Join-Path $conceptDir '_tools\contact_sheet.html'
if (-not $Only -and (Test-Path -LiteralPath $sheet)) {
    $out = Join-Path $outDir 'contact_sheet_5cats_3forms.png'
    $url = 'file:///' + ($sheet -replace '\\', '/')
    if (Take-Shot -Url $url -Png $out -W 1400 -H 900) { $log += 'OK   contact_sheet_5cats_3forms.png' }
    else { $log += 'FAIL contact_sheet_5cats_3forms.png' }
}
$log | Set-Content -LiteralPath (Join-Path $PSScriptRoot 'render_log.txt') -Encoding UTF8
$log | ForEach-Object { Write-Output $_ }
