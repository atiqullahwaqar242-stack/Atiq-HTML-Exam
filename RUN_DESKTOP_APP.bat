@echo off
setlocal
cd /d "%~dp0"
if exist "%~dp0dist\Atiq-HTML-Exam-2.0.0-Portable.exe" (
  start "Atiq HTML Exam" "%~dp0dist\Atiq-HTML-Exam-2.0.0-Portable.exe"
) else if exist "%~dp0dist\win-unpacked\Atiq HTML Exam.exe" (
  start "Atiq HTML Exam" "%~dp0dist\win-unpacked\Atiq HTML Exam.exe"
) else if exist "%~dp0node_modules\electron\dist\electron.exe" (
  call npm start
) else (
  start "Atiq HTML Exam" "%~dp0app\index.html"
)
endlocal
