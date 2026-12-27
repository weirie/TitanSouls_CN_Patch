param([string]$Game = "D:\Steam\steamapps\common\Titan Souls")
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not (Test-Path (Join-Path $Game "TITAN.exe"))) {
    Write-Host "[ERROR] Game folder not found: $Game" -ForegroundColor Red
    exit 1
}
Copy-Item -Force (Join-Path $root "files\gametext.xml") (Join-Path $Game "data\gametext.xml")
Copy-Item -Force (Join-Path $root "files\Andrios-Font.ttf") (Join-Path $Game "IMG\Andrios-Font.ttf")
$cfg = Join-Path $Game "data\config.txt"
$s = [IO.File]::ReadAllText($cfg)
$s2 = [regex]::Replace($s, 'lang="[^"]*"', 'lang="chinese"')
if ($s2 -ne $s) { [IO.File]::WriteAllText($cfg, $s2, (New-Object Text.UTF8Encoding($false))) }
Write-Host "[OK] Chinese patch applied."
Write-Host "Game folder: $Game"
