@echo off
setlocal
cd /d "%~dp0"

echo WARNING: This replaces the current local OneTrip data with the newest backup.
set /p confirm=Type RESTORE to continue: 
if /I not "%confirm%"=="RESTORE" (
  echo Restore cancelled.
  pause
  exit /b 0
)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$latest=Get-ChildItem 'Data_Backups' -Directory -ErrorAction SilentlyContinue | Sort-Object Name -Descending | Select-Object -First 1;" ^
  "if(-not $latest){throw 'No backup folder was found.'};" ^
  "if(Test-Path (Join-Path $latest.FullName 'App_Data')){Remove-Item 'App_Data' -Recurse -Force -ErrorAction SilentlyContinue;Copy-Item (Join-Path $latest.FullName 'App_Data') 'App_Data' -Recurse -Force};" ^
  "if(Test-Path (Join-Path $latest.FullName 'uploads')){Remove-Item 'wwwroot\\uploads' -Recurse -Force -ErrorAction SilentlyContinue;Copy-Item (Join-Path $latest.FullName 'uploads') 'wwwroot\\uploads' -Recurse -Force};" ^
  "Write-Host ('Restored backup: '+$latest.FullName)"
if errorlevel 1 goto :error
echo Restore completed.
pause
exit /b 0
:error
echo Restore failed. Make sure OneTrip is closed and a backup exists.
pause
exit /b 1
