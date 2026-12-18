@echo off
setlocal
set "PAGE=%~dp0tv.html"
where msedge >nul 2>nul && (
  start "" msedge --kiosk "%PAGE%" --edge-kiosk-type=fullscreen
  exit /b
)
where chrome >nul 2>nul && (
  start "" chrome --kiosk "%PAGE%"
  exit /b
)
start "" "%PAGE%"
