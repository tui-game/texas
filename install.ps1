# One-line installer for Terminal Texas Hold'em (https://github.com/tui-game/texas)
# Downloads the prebuilt native Windows executable from GitHub Releases (no Python required).
#
# Usage:
#   irm https://raw.githubusercontent.com/tui-game/texas/main/install.ps1 | iex
$ErrorActionPreference = "Stop"

$Repo = "tui-game/texas"
$Asset = "tx-windows-x64.zip"
$Version = if ($env:TX_VERSION) { $env:TX_VERSION } else { "latest" }
$InstallDir = if ($env:TX_INSTALL_DIR) { $env:TX_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "tx" }

if ($Version -eq "latest") {
    $Url = "https://github.com/$Repo/releases/latest/download/$Asset"
} else {
    $Url = "https://github.com/$Repo/releases/download/$Version/$Asset"
}

if ($env:TX_MIRROR) {
    $Url = "$($env:TX_MIRROR.TrimEnd('/'))/$Url"
}

$TmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("tx_install_" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $TmpDir | Out-Null

try {
    $ZipPath = Join-Path $TmpDir $Asset
    Write-Host "==> 正在下载 $Asset..." -ForegroundColor Cyan
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $Url -OutFile $ZipPath -UseBasicParsing

    Expand-Archive -Path $ZipPath -DestinationPath $TmpDir -Force
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

    $TargetExe = Join-Path $InstallDir "tx.exe"
    Move-Item -Path (Join-Path $TmpDir "tx.exe") -Destination $TargetExe -Force

    $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $PathParts = @()
    if ($UserPath) {
        $PathParts = $UserPath -split ";" | Where-Object { $_ -ne "" }
    }
    if ($PathParts -notcontains $InstallDir) {
        $NewUserPath = ($PathParts + $InstallDir) -join ";"
        [Environment]::SetEnvironmentVariable("Path", $NewUserPath, "User")
    }
    if (($env:Path -split ";") -notcontains $InstallDir) {
        $env:Path = "$InstallDir;$env:Path"
    }

    Write-Host ""
    Write-Host "安装成功: $TargetExe" -ForegroundColor Green
    Write-Host "推荐使用 Windows Terminal 运行：" -ForegroundColor Cyan
    Write-Host "  tx                          # 单机人机德州扑克（默认 4 人桌）"
    Write-Host "  tx --online --name 你的昵称  # 公网 6 位房间码约局 (tui-game.me)"
    Write-Host "  tx --host --name 你的昵称    # 开设局域网牌桌"
    Write-Host "  tx --lan  --name 你的昵称    # 自动加入同局域网牌桌"
} finally {
    Remove-Item -Path $TmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
