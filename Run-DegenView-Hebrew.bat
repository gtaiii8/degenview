@echo off
setlocal

rem Give the Hebrew build its own database, drawings, scripts, settings and cache.
if not defined APPDATA (
  echo APPDATA is not set. Start this launcher from a normal Windows user session.
  pause
  exit /b 1
)
if not defined LOCALAPPDATA set "LOCALAPPDATA=%APPDATA%"

set "DEGENVIEW_DATA_DIR=%APPDATA%\DegenView Hebrew\Data"
set "DEGENVIEW_CACHE_DIR=%LOCALAPPDATA%\DegenView Hebrew\Cache"

rem Avoid notification activation being routed to the original DegenView installation.
set "DEGENVIEW_NO_NOTIFICATIONS=1"

if not exist "%DEGENVIEW_DATA_DIR%" mkdir "%DEGENVIEW_DATA_DIR%"
if not exist "%DEGENVIEW_CACHE_DIR%" mkdir "%DEGENVIEW_CACHE_DIR%"

"%~dp0degenview.exe" %*
exit /b %ERRORLEVEL%
