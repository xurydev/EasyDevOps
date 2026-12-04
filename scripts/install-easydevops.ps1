$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/xurydev/EasyDevOps.git"
$InstallDir = "C:\EasyDevOps"

Write-Host "=== 1. Controleren/installeren van Git ===" -ForegroundColor Cyan
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    $gitInstaller = "$env:TEMP\Git-Installer.exe"
    Invoke-WebRequest -Uri "https://github.com/git-for-windows/git/releases/download/v2.47.1.windows.1/Git-2.47.1-64-bit.exe" -OutFile $gitInstaller
    Start-Process -FilePath $gitInstaller -ArgumentList "/VERYSILENT /NORESTART" -Wait
    $env:Path += ";C:\Program Files\Git\cmd"
}
git --version

Write-Host "=== 2. Controleren/installeren van .NET 8 SDK ===" -ForegroundColor Cyan
$dotnetScript = "$env:TEMP\dotnet-install.ps1"
Invoke-WebRequest -Uri "https://dot.net/v1/dotnet-install.ps1" -OutFile $dotnetScript
& $dotnetScript -Channel 8.0 -InstallDir "C:\Program Files\dotnet"
$env:Path += ";C:\Program Files\dotnet"
[Environment]::SetEnvironmentVariable("Path", $env:Path, [EnvironmentVariableTarget]::Machine)
dotnet --version

Write-Host "=== 3. Repository clonen van GitHub ===" -ForegroundColor Cyan
if (Test-Path $InstallDir) { Remove-Item -Recurse -Force $InstallDir }
git clone $RepoUrl $InstallDir

Write-Host "=== 4. EasyDevOps (.NET 8 frontend) starten ===" -ForegroundColor Cyan
Set-Location "$InstallDir\frontend"
dotnet restore
dotnet build --configuration Release
Start-Process -FilePath "dotnet" -ArgumentList "run --urls http://localhost:5050" -WorkingDirectory "$InstallDir\frontend"
Start-Sleep -Seconds 4
Write-Host "EasyDevOps draait nu op http://localhost:5050" -ForegroundColor Green
