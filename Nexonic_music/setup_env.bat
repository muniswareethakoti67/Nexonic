@echo off
echo Creating Python Virtual Environment...
python -m venv .venv
if errorlevel 1 (
    echo Failed to create virtual environment. Make sure python is installed and in your PATH.
    pause
    exit /b 1
)

echo.
echo Activating Virtual Environment and installing dependencies...
call .venv\Scripts\activate.bat
pip install -r requirements.txt
if errorlevel 1 (
    echo Failed to install dependencies.
    pause
    exit /b 1
)

echo.
echo Setup Complete! 
echo Now in VS Code, press Ctrl+Shift+P, type "Python: Select Interpreter" and select the one in ".venv" folder.
pause
