@echo off
rem Lanzador Windows para ftp lab (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0ftp-lab.ps1" %*
exit /b %ERRORLEVEL%
