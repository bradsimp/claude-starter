$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot

function Copy-New($from, $to) {
    Get-ChildItem -Path $from -Recurse -File -Force | Where-Object { $_.Name -ne '.gitkeep' } | ForEach-Object {
        $target = Join-Path $to $_.FullName.Substring($from.Length + 1)
        if (Test-Path -LiteralPath $target) {
            Write-Host "Kept yours: $target" -ForegroundColor Yellow
        } else {
            New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
            Copy-Item -LiteralPath $_.FullName -Destination $target
            Write-Host "Added: $target"
        }
    }
}

foreach ($folder in 'daily', 'projects', 'knowledge', 'meetings', 'templates', 'capture') {
    New-Item -ItemType Directory -Force -Path (Join-Path $HOME "Vault\$folder") | Out-Null
}
New-Item -ItemType Directory -Force -Path (Join-Path $HOME 'notes') | Out-Null

Copy-New (Join-Path $repo 'vault') (Join-Path $HOME 'Vault')
Copy-New (Join-Path $repo 'claude\memory') (Join-Path $HOME 'memory')
Copy-New (Join-Path $repo 'claude\commands') (Join-Path $HOME '.claude\commands')
Copy-New (Join-Path $repo 'claude\agents') (Join-Path $HOME '.claude\agents')
Copy-New (Join-Path $repo 'dashboard') (Join-Path $HOME 'dashboard')

foreach ($file in 'CLAUDE.md', 'settings.json') {
    $target = Join-Path $HOME ".claude\$file"
    if (Test-Path -LiteralPath $target) {
        Write-Host "Kept yours: $target (/setup-me will offer to combine them)" -ForegroundColor Yellow
    } else {
        Copy-Item -LiteralPath (Join-Path $repo "claude\$file") -Destination $target
        Write-Host "Added: $target"
    }
}

$obsidian = Get-ChildItem "$env:LOCALAPPDATA\Programs\Obsidian\Obsidian.exe", "$env:LOCALAPPDATA\Obsidian\Obsidian.exe", "$env:ProgramFiles\Obsidian\Obsidian.exe" -ErrorAction SilentlyContinue
if (-not $obsidian) {
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        winget install --id Obsidian.Obsidian -e --accept-source-agreements --accept-package-agreements
        if ($LASTEXITCODE -ne 0) { Write-Host 'Obsidian did not install. Get it from https://obsidian.md/download' -ForegroundColor Yellow }
    } else {
        Write-Host 'Install Obsidian from https://obsidian.md/download' -ForegroundColor Yellow
    }
}

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Host 'Claude Code was not found. See "Before you start" in the README.' -ForegroundColor Yellow
}

Write-Host ''
Write-Host 'Files are in place. Next:' -ForegroundColor Green
Write-Host "1. Obsidian > Open folder as vault > $(Join-Path $HOME 'Vault')"
Write-Host '2. Run: claude'
Write-Host '3. Type: /setup-me'
Write-Host '4. Then type: /setup-dashboard'
