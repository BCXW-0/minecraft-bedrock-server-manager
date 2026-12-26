@echo off
setlocal
rem Resolve inbox modules when launched from a PowerShell 7 session.
set "PSModulePath=%SystemRoot%\System32\WindowsPowerShell\v1.0\Modules;%PSModulePath%"
PowerShell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Admin.ps1" %*
exit /b %ERRORLEVEL%
