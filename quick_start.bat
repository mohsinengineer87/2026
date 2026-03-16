@echo off
REM PASTA Scalability App - Quick Start Script (Windows)

echo ============================================
echo PASTA Scalability Research Tool - Setup
echo ============================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo X Python is not installed. Please install Python 3.8+ first.
    pause
    exit /b 1
)

echo [OK] Python detected
python --version
echo.

REM Check if pip is installed
pip --version >nul 2>&1
if errorlevel 1 (
    echo X pip is not installed. Please install pip first.
    pause
    exit /b 1
)

echo [OK] pip detected
echo.

REM Install dependencies
echo Installing required packages...
echo This may take a few minutes...
echo.

pip install -r requirements.txt

if errorlevel 1 (
    echo.
    echo X Installation failed. Please check the error messages above.
    echo.
    echo Manual installation:
    echo   pip install streamlit plotly pandas numpy scikit-learn
    echo   streamlit run pasta_scalability_app.py
    pause
    exit /b 1
)

echo.
echo [OK] All dependencies installed successfully!
echo.
echo Launching PASTA Scalability App...
echo The app will open in your default browser at http://localhost:8501
echo.
echo Press Ctrl+C to stop the app
echo.

streamlit run pasta_scalability_app.py

pause
