@echo off
setlocal
cd /d "%~dp0"
echo Extracting offline package...
tar -xf word-ai-editor-offline.zip
if errorlevel 1 goto fail
cd word-ai-editor-offline
powershell -ExecutionPolicy Bypass -File .\install-offline.ps1
pause
exit /b 0
:fail
echo Extract failed. Make sure word-ai-editor-offline.zip is next to this file.
pause
exit /b 1
