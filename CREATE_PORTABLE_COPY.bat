@echo off
setlocal
cd /d "%~dp0"

echo Close OneTrip and Visual Studio before creating the portable copy.
echo This package includes App_Data and uploaded pictures, so another device opens the same latest data.
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$source=(Resolve-Path '.').Path;" ^
  "$parent=Split-Path $source -Parent;" ^
  "$stamp=Get-Date -Format 'yyyyMMdd-HHmmss';" ^
  "$name='OneTrip-Portable-'+$stamp;" ^
  "$dest=Join-Path $parent $name;" ^
  "New-Item -ItemType Directory -Force -Path $dest | Out-Null;" ^
  "$exclude=@('bin','obj','.vs','Data_Backups');" ^
  "Get-ChildItem $source -Force | Where-Object {$exclude -notcontains $_.Name} | ForEach-Object {Copy-Item $_.FullName $dest -Recurse -Force};" ^
  "$zip=$dest+'.zip';" ^
  "if(Test-Path $zip){Remove-Item $zip -Force};" ^
  "Compress-Archive -Path (Join-Path $dest '*') -DestinationPath $zip -Force;" ^
  "Write-Host ('Portable project created: '+$zip)"
if errorlevel 1 goto :error
echo.
echo Portable project created successfully beside this project folder.
pause
exit /b 0
:error
echo Portable copy failed. Close the running website and try again.
pause
exit /b 1
