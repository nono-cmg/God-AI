@echo off
setlocal
cd /d "%~dp0"
set "GIT=C:\Program Files\Git\cmd\git.exe"

echo Checking Git installation...
"%GIT%" --version
if errorlevel 1 goto error

echo.
echo Pushing the learning plan to GitHub...
"%GIT%" -c safe.directory=C:/Users/18396/Documents/Codex/2026-07-25/xian/outputs config http.sslBackend openssl
"%GIT%" -c safe.directory=C:/Users/18396/Documents/Codex/2026-07-25/xian/outputs config credential.helper manager
"%GIT%" -c safe.directory=C:/Users/18396/Documents/Codex/2026-07-25/xian/outputs add .
"%GIT%" -c safe.directory=C:/Users/18396/Documents/Codex/2026-07-25/xian/outputs commit -m "chore: add GitHub push helper"
"%GIT%" -c safe.directory=C:/Users/18396/Documents/Codex/2026-07-25/xian/outputs push -u origin main
if errorlevel 1 goto error

echo.
echo Push completed successfully.
goto finish

:error
echo.
echo Push failed. Please send the error shown above to Codex.

:finish
echo.
pause
endlocal
