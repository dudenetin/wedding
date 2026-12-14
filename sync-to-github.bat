@echo off
cd /d "%~dp0"
git add -A
git commit -m "Auto-update wedding one-pager (%date% %time%)"
git push origin main
if %errorlevel% equ 0 (
  echo.
  echo Successfully pushed to GitHub! GitHub Pages will auto-deploy in ~30 seconds.
) else (
  echo.
  echo Push failed or nothing new to commit.
)
pause
