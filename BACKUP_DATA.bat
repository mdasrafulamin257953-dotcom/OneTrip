@echo off
setlocal
cd /d "%~dp0"

echo Close OneTrip before creating a backup so the database is copied safely.
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$stamp=Get-Date -Format 'yyyyMMdd-HHmmss';" ^
  "$dest=Join-Path '%~dp0' ('Data_Backups\\'+$stamp);" ^
  "New-Item -ItemType Directory -Force -Path $dest | Out-Null;" ^
  "if(Test-Path 'App_Data'){Copy-Item 'App_Data' (Join-Path $dest 'App_Data') -Recurse -Force};" ^
  "if(Test-Path 'wwwroot\\uploads'){Copy-Item 'wwwroot\\uploads' (Join-Path $dest 'uploads') -Recurse -Force};" ^
  "Write-Host ('Backup created: '+$dest)"
if errorlevel 1 goto :error
echo.
echo Your latest accounts, bookings, attendance and uploaded pictures are backed up.
pause
exit /b 0
:error
echo Backup failed. Close Visual Studio and the running website, then try again.
pause
exit /b 1
