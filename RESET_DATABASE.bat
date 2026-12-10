@echo off
setlocal
cd /d "%~dp0"

echo DANGER: This permanently removes all local accounts, bookings, attendance and activity history.
echo Use BACKUP_DATA.bat first if you need to keep anything.
set /p confirm=Type RESET-ONETRIP to continue: 
if /I not "%confirm%"=="RESET-ONETRIP" (
  echo Database reset cancelled.
  pause
  exit /b 0
)
if exist "App_Data\OneTrip.db" del /q "App_Data\OneTrip.db"
if exist "App_Data\OneTrip.db-shm" del /q "App_Data\OneTrip.db-shm"
if exist "App_Data\OneTrip.db-wal" del /q "App_Data\OneTrip.db-wal"
echo OneTrip database was reset. Demo data will be recreated when the project starts.
pause
