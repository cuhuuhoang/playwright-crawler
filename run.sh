#!/usr/bin/env bash
set -euo pipefail

PYTHON_BIN="${PYTHON_BIN:-python}"
HTML_FILE="${HTML_FILE:-page.html}"
OUTPUT_JSON="${OUTPUT_JSON:-article.json}"
WAIT_SECONDS="${WAIT_SECONDS:-30}"
URL="${1:-https://vnexpress.net/tuoi-35-lam-sep-nhung-so-khong-xin-duoc-viec-neu-that-nghiep-dot-xuat-4866122.html}"

# Ensure Chromium is present for Playwright (idempotent).
${PYTHON_BIN} -m playwright install chromium >/dev/null

${PYTHON_BIN} crawler.py --url "${URL}" --download --extract --html-file "${HTML_FILE}" --output "${OUTPUT_JSON}" --wait-seconds "${WAIT_SECONDS}"

echo "Saved HTML to ${HTML_FILE}"
echo "Saved JSON to ${OUTPUT_JSON}"
echo "URL: ${URL}"
