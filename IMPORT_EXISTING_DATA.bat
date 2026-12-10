@echo off
setlocal
cd /d "%~dp0"

echo ONETRIP DATA IMPORT
echo ===================
echo Close Visual Studio and stop both the old and new OneTrip websites first.
echo This imports the old database and uploaded pictures into this updated project.
echo.
set /p "OLDPROJECT=Paste the full path of your OLD OneTrip project folder: "
if "%OLDPROJECT%"=="" (
  echo No folder was entered. Import cancelled.
  pause
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference='Stop';" ^
  "$source=(Resolve-Path $env:OLDPROJECT).Path;" ^
  "$target=(Resolve-Path '.').Path;" ^
  "if($source -eq $target){throw 'The old and new project folders cannot be the same.'};" ^
  "$sourceDb=Join-Path $source 'App_Data\OneTrip.db';" ^
  "if(-not (Test-Path $sourceDb)){$sourceDb=Join-Path $source 'OneTrip.db'};" ^
  "if(-not (Test-Path $sourceDb)){throw 'No OneTrip.db was found in the selected old project.'};" ^
  "$stamp=Get-Date -Format 'yyyyMMdd-HHmmss';" ^
  "$safety=Join-Path $target ('Data_Backups\before-import-'+$stamp);" ^
  "New-Item -ItemType Directory -Force -Path $safety | Out-Null;" ^
  "if(Test-Path (Join-Path $target 'App_Data')){Copy-Item (Join-Path $target 'App_Data') (Join-Path $safety 'App_Data') -Recurse -Force};" ^
  "if(Test-Path (Join-Path $target 'wwwroot\uploads')){Copy-Item (Join-Path $target 'wwwroot\uploads') (Join-Path $safety 'uploads') -Recurse -Force};" ^
  "$targetData=Join-Path $target 'App_Data';New-Item -ItemType Directory -Force -Path $targetData | Out-Null;" ^
  "Remove-Item (Join-Path $targetData 'OneTrip.db*') -Force -ErrorAction SilentlyContinue;" ^
  "Copy-Item $sourceDb (Join-Path $targetData 'OneTrip.db') -Force;" ^
  "$sourceUploads=Join-Path $source 'wwwroot\uploads';" ^
  "if(Test-Path $sourceUploads){$targetUploads=Join-Path $target 'wwwroot\uploads';Remove-Item $targetUploads -Recurse -Force -ErrorAction SilentlyContinue;Copy-Item $sourceUploads $targetUploads -Recurse -Force};" ^
  "Write-Host ('Imported database: '+$sourceDb);" ^
  "Write-Host ('Safety backup of the new folder: '+$safety)"
if errorlevel 1 goto :error

echo.
echo Import completed. Open OneTrip.sln and run the updated project.
echo The application will add any new compatible tables without deleting imported records.
pause
exit /b 0

:error
echo.
echo Import failed. Check the old project path and make sure both websites are closed.
pause
exit /b 1
