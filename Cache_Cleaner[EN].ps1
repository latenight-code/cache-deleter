$ErrorActionPreference = 'SilentlyContinue'

function Show-Loader {
    param([string]$Message)
    Write-Host $Message
    Write-Host '[' -NoNewline
    foreach ($i in 1..8) {
        Start-Sleep -Seconds 1
        Write-Host '#' -NoNewline
    }
    Write-Host '] Done.'
}

function Remove-UserCaches {
    param(
        [string]$RelativeDataRoot,
        [string[]]$Subfolders
    )
    $userDirs = Get-ChildItem -Path 'C:\Users' -Directory -ErrorAction SilentlyContinue
    foreach ($userDir in $userDirs) {
        $dataRoot = Join-Path $userDir.FullName $RelativeDataRoot
        foreach ($name in $Subfolders) {
            $target = Join-Path $dataRoot $name
            if (Test-Path -LiteralPath $target) {
                Remove-Item -LiteralPath $target -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}

Clear-Host
Write-Host '==========================================' -ForegroundColor Magenta
Write-Host '  FiveM/RedM Cache Cleaner by: Lc-Devs' -ForegroundColor Magenta
Write-Host '                Scrn88' -ForegroundColor Magenta
Write-Host '==========================================' -ForegroundColor Magenta
Write-Host ''

$var = Read-Host 'Push F For FiveM Or R For RedM! (F/R)'

switch -Regex ($var.Trim()) {
    '^[Ff]$' {
        Clear-Host
        Show-Loader -Message 'Deleting FiveM cache...'
        Remove-UserCaches -RelativeDataRoot 'AppData\Local\FiveM\FiveM.app\data' -Subfolders @('cache', 'nui-storage', 'server-cache')
        Clear-Host
        Write-Host 'FiveM cache files deleted!' -ForegroundColor Green
    }
    '^[Rr]$' {
        Clear-Host
        Show-Loader -Message 'Deleting RedM cache...'
        Remove-UserCaches -RelativeDataRoot 'AppData\Local\RedM\RedM.app\data' -Subfolders @('cache', 'server-cache', 'server-cache-priv', 'nui-storage')
        Clear-Host
        Write-Host 'RedM cache files deleted!' -ForegroundColor Green
    }
    default {
        Write-Host 'Invalid selection. Closing...' -ForegroundColor Red
        Start-Sleep -Seconds 2
        exit 1
    }
}

Read-Host 'Press Enter to exit'
