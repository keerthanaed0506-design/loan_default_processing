#!/usr/bin/env bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
echo
echo "Setup complete. Activate the virtual environment with: source .venv/bin/activate"
echo