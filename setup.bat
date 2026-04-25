@echo off
echo Setting up Medical Scan Project...

cd /d "%~dp0backend"

echo Creating virtual environment...
py -3.11 -m venv mediscan_env

echo Activating environment...
call mediscan_env\Scripts\activate

echo Installing dependencies...
python -m pip install --upgrade pip
pip install -r requirements.txt

echo Creating models folder...
mkdir models 2>nul

echo.
echo ✅ Setup completed!
echo.
echo To run the application:
echo 1. Go to backend: cd backend
echo 2. Activate environment: mediscan_env\Scripts\activate
echo 3. Run: python app.py
echo.
echo This setup uses Python 3.11 for TensorFlow compatibility.
echo.
pause
