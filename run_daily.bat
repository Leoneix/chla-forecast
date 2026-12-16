@echo off
setlocal

pushd "%~dp0"

powershell -NoProfile -Command "$ist = [DateTimeOffset]::UtcNow.ToOffset([TimeSpan]::FromMinutes(330)); if ($ist.TimeOfDay -lt [TimeSpan]::FromMinutes(1052)) { [Console]::Error.WriteLine('ERROR: This pipeline can only run at or after 17:32 IST.'); exit 1 }"
if errorlevel 1 (
    popd
    exit /b 1
)

set "PYTHON_EXE="
if defined INCOIS_PYTHON if exist "%INCOIS_PYTHON%" set "PYTHON_EXE=%INCOIS_PYTHON%"
if not defined PYTHON_EXE if exist "%~dp0.venv\Scripts\python.exe" set "PYTHON_EXE=%~dp0.venv\Scripts\python.exe"
if not defined PYTHON_EXE if exist "C:\Program Files\Python313\python.exe" set "PYTHON_EXE=C:\Program Files\Python313\python.exe"
if not defined PYTHON_EXE set "PYTHON_EXE=python"

"%PYTHON_EXE%" run_daily.py %*
set "EXIT_CODE=%ERRORLEVEL%"

popd
exit /b %EXIT_CODE%
