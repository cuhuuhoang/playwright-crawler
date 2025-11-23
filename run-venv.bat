@echo off
setlocal
set "SCRIPT_DIR=%~dp0"

rem Prefer the local venv Python if it exists; fallback to PYTHON_BIN or python.
if exist "%SCRIPT_DIR%\.venv\Scripts\python.exe" (
  set "PYTHON_BIN=%SCRIPT_DIR%\.venv\Scripts\python.exe"
) else (
  if "%PYTHON_BIN%"=="" set "PYTHON_BIN=python"
)

set "HTML_FILE=%HTML_FILE%"
if "%HTML_FILE%"=="" set "HTML_FILE=page.html"

set "OUTPUT_JSON=%OUTPUT_JSON%"
if "%OUTPUT_JSON%"=="" set "OUTPUT_JSON=article.json"

set "WAIT_SECONDS=%WAIT_SECONDS%"
if "%WAIT_SECONDS%"=="" set "WAIT_SECONDS=30"

set "URL=%1"
if "%URL%"=="" set "URL=https://vnexpress.net/tuoi-35-lam-sep-nhung-so-khong-xin-duoc-viec-neu-that-nghiep-dot-xuat-4866122.html"

"%PYTHON_BIN%" -m playwright install chromium >NUL

"%PYTHON_BIN%" "%SCRIPT_DIR%crawler.py" --url "%URL%" --download --extract --html-file "%HTML_FILE%" --output "%OUTPUT_JSON%" --wait-seconds "%WAIT_SECONDS%"

echo Saved HTML to %HTML_FILE%
echo Saved JSON to %OUTPUT_JSON%
echo URL: %URL%
