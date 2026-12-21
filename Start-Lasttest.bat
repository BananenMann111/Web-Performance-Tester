@echo off
setlocal
cd /d "%~dp0"
set "K6_BROWSER_EXECUTABLE_PATH=C:\Program Files\Google\Chrome\Application\chrome.exe"
echo.
echo === k6 Website Load Test ===
echo Only test websites you own or have permission to test.
echo.
echo Select test mode:
echo   1 = Browser: Chromium loads the page and its resources. High system usage.
echo   2 = HTTP: Lightweight virtual users. Requests only the entered URL.
choice /C 12 /N /M "Select 1 or 2: "
if errorlevel 2 goto chooseHttp
if errorlevel 1 goto chooseBrowser

echo Invalid selection.
pause
exit /b 1

:chooseBrowser
set "MODE=browser"
set "DEFAULT_VUS=1"
goto askSettings

:chooseHttp
set "MODE=http"
set "DEFAULT_VUS=5"

:askSettings
echo.
set "TARGET_URL="
set /p "TARGET_URL=Enter website address, e.g. http://localhost/: "
if not defined TARGET_URL (
  echo No address entered.
  pause
  exit /b 1
)
echo.
set "VUS="
set /p "VUS=Enter the number of concurrent users. Press Enter to use %DEFAULT_VUS%: "
if not defined VUS set "VUS=%DEFAULT_VUS%"
set "DURATION="
set /p "DURATION=Enter the test duration, e.g. 30s or 1m. Press Enter for 30s."
if not defined DURATION set "DURATION=30s"
echo.
echo Starting %MODE%-test with %VUS% concurrent users for %DURATION%.
echo.
if /I "%MODE%"=="browser" goto runBrowser
k6.exe run -e TARGET_URL="%TARGET_URL%" -e VUS=%VUS% -e DURATION=%DURATION% http-test.js
goto finished

:runBrowser
k6.exe run -e TARGET_URL="%TARGET_URL%" -e VUS=%VUS% -e DURATION=%DURATION% test.js

:finished
echo.
pause
