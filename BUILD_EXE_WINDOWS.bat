@echo off
setlocal
cd /d "%~dp0"
title Atiq HTML Exam - Windows EXE Builder
color 1F

echo ======================================================
echo        ATIQ HTML EXAM - WINDOWS APP BUILDER
echo ======================================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js was not found.
  echo Install Node.js LTS from https://nodejs.org/ and run this file again.
  echo.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo npm was not found. Reinstall Node.js LTS and try again.
  pause
  exit /b 1
)

echo Node.js and npm were found.
echo.
if not exist "node_modules\electron\package.json" (
  echo First-time setup: downloading the required desktop build tools...
  echo An internet connection is needed only for this setup step.
  call npm install
  if errorlevel 1 goto failed
) else (
  echo Desktop build tools are already installed.
)

echo.
echo Building the Windows installer and portable EXE...
call npm run dist
if errorlevel 1 goto failed

echo.
echo ======================================================
echo BUILD COMPLETED SUCCESSFULLY
echo Open the dist folder to find the EXE files.
echo The finished application itself works offline.
echo ======================================================
explorer "%~dp0dist"
pause
exit /b 0

:failed
echo.
echo BUILD FAILED. Check the error messages above.
echo Make sure internet is connected for the first build.
pause
exit /b 1
