@echo off
cd /d "%~dp0"
dotnet run --project BSInstaller -c Release -- uninstall "%~dp0."
pause
