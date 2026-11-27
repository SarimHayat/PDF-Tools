#!/usr/bin/env bash
cd "$(dirname "$0")"
command -v python3 >/dev/null || { echo "Install Python 3 first (python.org)"; exit 1; }
if [ ! -d .venv ]; then
  echo "First run: setting things up (about 5 minutes)..."
  python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt || { rm -rf .venv; echo "Setup failed."; exit 1; }
  pip install -r requirements-extra.txt || echo "Some extra tools could not be installed. The rest will still work."
fi
. .venv/bin/activate
(sleep 2; (open http://localhost:8000 || xdg-open http://localhost:8000) >/dev/null 2>&1) &
python -m uvicorn app.main:app --port 8000
