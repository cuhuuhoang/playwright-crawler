# Playwright crawler

Simple Playwright setup to scrape a VnExpress article (content + comments) without Selenium or Docker.

## Quick start

1) Install deps:
```bash
pip install -r requirements.txt
python -m playwright install chromium
```

2) Full run (download HTML → extract article + comments):
```bash
bash run.sh [URL]
```
`HTML_FILE` and `OUTPUT_JSON` can be overridden via env vars, e.g. `HTML_FILE=page.html OUTPUT_JSON=article.json bash run.sh`.
Set `PYTHON_BIN` if your Python 3 executable is not `python3`. Use `WAIT_SECONDS` (default 30) to adjust page load timeout for slow networks.
`URL` arg overrides the article to fetch; defaults to the sample VnExpress article if omitted.

Manual steps (if preferred):
```bash
python3 crawler.py --url <URL> --download --html-file page.html
python3 crawler.py --url <URL> --extract --html-file page.html --output article.json
```

Notes:
- Uses headless Chromium from Playwright, no Selenium server required.
- Selectors are tailored to current VnExpress markup (`title-detail`, `fck_detail`, comment blocks under `#list_comment`). Adjust in `crawler.py` if the site changes.
- The scraper tries multiple "Xem thêm" selectors to load more comments; increase `--wait-seconds` or `max_clicks` inside `load_more_comments` if pages become heavier.
