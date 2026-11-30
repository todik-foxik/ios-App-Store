@echo off
set VERSION=8.9
set DIST=%USERPROFILE%\.gradle\manual-wrapper\gradle-%VERSION%
if not exist "%DIST%\bin\gradle.bat" (
  if not exist "%USERPROFILE%\.gradle\manual-wrapper" mkdir "%USERPROFILE%\.gradle\manual-wrapper"
  powershell -NoProfile -Command "Invoke-WebRequest -Uri https://services.gradle.org/distributions/gradle-%VERSION%-bin.zip -OutFile '%USERPROFILE%\.gradle\manual-wrapper\gradle-%VERSION%-bin.zip'; Expand-Archive -Force '%USERPROFILE%\.gradle\manual-wrapper\gradle-%VERSION%-bin.zip' '%USERPROFILE%\.gradle\manual-wrapper'"
)
call "%DIST%\bin\gradle.bat" -p "%~dp0" %*
