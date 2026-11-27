# File tools

27 PDF, document and image tools. Free, runs on your own computer.

## Run it (Windows)
1. Install **LibreOffice** (libreoffice.org) and **Python 3.12** (python.org). Tick "Add python.exe to PATH".
2. Double-click **run.bat**. First run takes a few minutes. Your browser opens at http://localhost:8000.
3. To stop, close the black window.

Mac/Linux: same installs, then run `./run.sh`.

## Two ways to open it
- **run.bat (all 27 tools).**
- **Double-click app/static/index.html (17 tools, no install).** Tools tagged "server" won't work this way.

## Which tools need the server (tagged "server")
Word/PowerPoint/Excel to PDF, Word to JPG (LibreOffice), PDF to Word/Excel/PowerPoint,
Protect, Unlock, Repair. Everything else runs inside the browser page.

## Not included
HTML to PDF, PDF to PDF/A, JPG to Word (needs OCR), and the "edit PDF text" editor.

## Files
- app/static/: the website (index.html, tools.js = list of tools, core.js = PDF logic, vendor/ = libraries)
- app/main.py: the server
- Dockerfile + docker-compose.yml: optional, for deploying later
