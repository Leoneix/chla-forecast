#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
VENV="${INCOIS_VENV:-$HOME/venvs/chla-forecast}"
RUN_DATE="$(TZ=Asia/Kolkata date +%F)"

if [[ ! -f "$VENV/bin/activate" ]]; then
    echo "Python environment not found: $VENV" >&2
    echo "Set INCOIS_VENV to the environment's path or create it there." >&2
    exit 1
fi

cd "$SCRIPT_DIR"
source "$VENV/bin/activate"

# python -m pip install -r "$SCRIPT_DIR/requirements.txt"

echo "Running INCOIS pipeline for $RUN_DATE"
python run_daily.py --bootstrap --date "$RUN_DATE"
python run_daily.py --date "$RUN_DATE"
