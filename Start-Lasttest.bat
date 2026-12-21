@echo off
setlocal
cd /d "%~dp0"
set "K6_BROWSER_EXECUTABLE_PATH=C:\Program Files\Google\Chrome\Application\chrome.exe"
echo.
echo === k6 Website-Lasttest ===
echo Nur eigene Websites oder Websites mit Erlaubnis testen.
echo.
echo Modus waehlen:
echo   1 = Browser: Chromium laedt Seite und Ressourcen; hohe Rechnerlast.
echo   2 = HTTP: leichte virtuelle Nutzer; nur die eingegebene URL.
choice /C 12 /N /M "Auswahl 1 oder 2: "
if errorlevel 2 goto chooseHttp
if errorlevel 1 goto chooseBrowser

echo Ungueltige Auswahl.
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
set /p "TARGET_URL=Website-Adresse eingeben, z.B. http://localhost/: "
if not defined TARGET_URL (
  echo Keine Adresse eingegeben.
  pause
  exit /b 1
)
echo.
set "VUS="
set /p "VUS=Gleichzeitige Nutzerzahl eingeben; Enter nimmt %DEFAULT_VUS%: "
if not defined VUS set "VUS=%DEFAULT_VUS%"
set "DURATION="
set /p "DURATION=Dauer eingeben, z.B. 30s oder 1m; Enter nimmt 30s: "
if not defined DURATION set "DURATION=30s"
echo.
echo Starte %MODE%-Test mit %VUS% gleichzeitigen Nutzern fuer %DURATION%.
echo.
if /I "%MODE%"=="browser" goto runBrowser
k6.exe run -e TARGET_URL="%TARGET_URL%" -e VUS=%VUS% -e DURATION=%DURATION% http-test.js
goto finished

:runBrowser
k6.exe run -e TARGET_URL="%TARGET_URL%" -e VUS=%VUS% -e DURATION=%DURATION% test.js

:finished
echo.
pause
