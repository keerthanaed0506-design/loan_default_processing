@echo off
python -m venv .venv
call .venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
echo.
echo Setup complete. To activate the virtual environment run:
echo    call .venv\Scripts\activate
echo.