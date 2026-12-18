@echo off
cd /d "%~dp0"
dotnet run --project BSInstaller -c Release -- install "%~dp0."
pause
