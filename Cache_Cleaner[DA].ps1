$ErrorActionPreference = 'SilentlyContinue'

function Show-Banner {
    Clear-Host
    try { $Host.UI.RawUI.WindowTitle = 'FiveM/RedM Cache Cleaner.' } catch {}
    Write-Host ''
    Write-Host '==========================================' -ForegroundColor Magenta
    Write-Host '  FiveM/RedM Cache Cleaner by: Lc-Devs' -ForegroundColor Magenta
    Write-Host '               Scrn88' -ForegroundColor Magenta
    Write-Host '==========================================' -ForegroundColor Magenta
    Write-Host ''
}

function Show-Loader {
    param([string]$Message)
    Write-Host $Message -ForegroundColor Magenta
    Write-Host '[' -NoNewline
    for ($i = 1; $i -le 8; $i++) {
        Write-Host '#' -NoNewline -ForegroundColor Magenta
        Start-Sleep -Seconds 1
    }
    Write-Host '] Klar.' -ForegroundColor Magenta
}

function Get-UserProfilePaths {
    if (-not (Test-Path -LiteralPath 'C:\Users')) { return @() }
    Get-ChildItem -LiteralPath 'C:\Users' -Directory -ErrorAction SilentlyContinue |
        ForEach-Object { $_.FullName }
}

function Remove-FiveMCaches {
    $paths = @(
        'AppData\Local\FiveM\FiveM.app\data\cache',
        'AppData\Local\FiveM\FiveM.app\data\nui-storage',
        'AppData\Local\FiveM\FiveM.app\data\server-cache'
    )
    foreach ($profileRoot in (Get-UserProfilePaths)) {
        foreach ($rel in $paths) {
            $full = Join-Path $profileRoot $rel
            if (Test-Path -LiteralPath $full) {
                Remove-Item -LiteralPath $full -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}

function Remove-RedMCaches {
    $paths = @(
        'AppData\Local\RedM\RedM.app\data\cache',
        'AppData\Local\RedM\RedM.app\data\server-cache',
        'AppData\Local\RedM\RedM.app\data\server-cache-priv',
        'AppData\Local\RedM\RedM.app\data\nui-storage'
    )
    foreach ($profileRoot in (Get-UserProfilePaths)) {
        foreach ($rel in $paths) {
            $full = Join-Path $profileRoot $rel
            if (Test-Path -LiteralPath $full) {
                Remove-Item -LiteralPath $full -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}

Show-Banner
$choice = Read-Host 'Tryk F for FiveM eller R for RedM! (F/R)'

switch -Regex ($choice.Trim()) {
    '^[Ff]$' {
        Clear-Host
        Show-Loader 'Sletter FiveM cache...'
        Remove-FiveMCaches
        Clear-Host
        try { $Host.UI.RawUI.ForegroundColor = 'Green' } catch {}
        Write-Host 'FiveM cache-filer slettet!' -ForegroundColor Green
        try { $Host.UI.RawUI.ForegroundColor = 'Gray' } catch {}
        $null = Read-Host 'Tryk Enter for at lukke'
        exit 0
    }
    '^[Rr]$' {
        Clear-Host
        Show-Loader 'Sletter RedM cache...'
        Remove-RedMCaches
        Clear-Host
        try { $Host.UI.RawUI.ForegroundColor = 'Green' } catch {}
        Write-Host 'RedM cache-filer slettet!' -ForegroundColor Green
        try { $Host.UI.RawUI.ForegroundColor = 'Gray' } catch {}
        $null = Read-Host 'Tryk Enter for at lukke'
        exit 0
    }
    default {
        Write-Host 'Ugyldigt valg. Lukker...' -ForegroundColor Red
        Start-Sleep -Seconds 2
        exit 1
    }
}
