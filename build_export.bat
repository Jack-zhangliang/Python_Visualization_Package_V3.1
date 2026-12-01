@echo off
cd /d "%~dp0"

where python >nul 2>nul
if errorlevel 1 (
  echo Python was not found on PATH.
  echo You can still open index.html directly; the preview needs no Python.
  pause
  exit /b 1
)

echo [1/2] Preparing dashboard data from supports\data\ghgrp_unit_emissions.csv ...
python supports\python\prepare_dashboard_data.py supports\data\ghgrp_unit_emissions.csv supports\data\dashboard_data.js
if errorlevel 1 goto fail

echo [2/2] Building export.html ...
python supports\python\export_dashboard.py
if errorlevel 1 goto fail

echo.
echo Done. Open export.html in a browser, or copy that single file anywhere.
pause
exit /b 0

:fail
echo.
echo Generation failed. See the messages above.
pause
exit /b 1
