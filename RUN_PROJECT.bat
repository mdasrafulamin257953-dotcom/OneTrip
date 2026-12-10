@echo off
setlocal
cd /d "%~dp0"
echo Restoring OneTrip packages...
dotnet restore OneTrip.csproj
if errorlevel 1 goto :error
echo.
echo Starting OneTrip at http://localhost:5158
dotnet run --project OneTrip.csproj --launch-profile "OneTrip (HTTP)"
goto :eof
:error
echo.
echo OneTrip could not start. Make sure the .NET 10 SDK is installed.
pause
exit /b 1
