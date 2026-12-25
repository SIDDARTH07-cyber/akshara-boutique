@echo off
setlocal
cd /d "%~dp0"
echo AKSHARA BOUTIQUE - TELUGU ANDROID BUILD
where node >nul 2>nul || (echo Install Node.js LTS first.& pause & exit /b 1)
where npm >nul 2>nul || (echo npm not found.& pause & exit /b 1)
if not exist node_modules call npm install || (echo npm install failed.& pause & exit /b 1)
if not exist android call npx cap add android || (echo Android platform setup failed.& pause & exit /b 1)
call npm run android:sync || (echo Build/sync failed. Check errors.& pause & exit /b 1)
call npx cap open android
pause
