@echo off
setlocal

set "PYTHON_BIN=%PYTHON_BIN%"
if "%PYTHON_BIN%"=="" set "PYTHON_BIN=python"

set "HTML_FILE=%HTML_FILE%"
if "%HTML_FILE%"=="" set "HTML_FILE=page.html"

set "OUTPUT_JSON=%OUTPUT_JSON%"
if "%OUTPUT_JSON%"=="" set "OUTPUT_JSON=article.json"

set "WAIT_SECONDS=%WAIT_SECONDS%"
if "%WAIT_SECONDS%"=="" set "WAIT_SECONDS=30"

set "URL=%1"
if "%URL%"=="" set "URL=https://vnexpress.net/tuoi-35-lam-sep-nhung-so-khong-xin-duoc-viec-neu-that-nghiep-dot-xuat-4866122.html"

%PYTHON_BIN% -m playwright install chromium >NUL

%PYTHON_BIN% crawler.py --url "%URL%" --download --extract --html-file "%HTML_FILE%" --output "%OUTPUT_JSON%" --wait-seconds "%WAIT_SECONDS%"

echo Saved HTML to %HTML_FILE%
echo Saved JSON to %OUTPUT_JSON%
echo URL: %URL%
