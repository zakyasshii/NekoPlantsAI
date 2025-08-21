@echo off
REM NekoPlant Installation Script for Windows
REM This script automates the setup process for the NekoPlant project

echo 🌿 Welcome to NekoPlant Installation! 🌿
echo ==========================================

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Python is not installed. Please install Python 3.8+ first.
    echo Visit: https://python.org/downloads/
    pause
    exit /b 1
)

REM Check Python version
for /f "tokens=2" %%i in ('python --version 2^>^&1') do set PYTHON_VERSION=%%i
echo ✅ Python %PYTHON_VERSION% detected

REM Check if pip is installed
pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ pip is not installed. Please install pip first.
    pause
    exit /b 1
)

echo ✅ pip detected

REM Create virtual environment
echo 🔧 Creating virtual environment...
python -m venv venv

if %errorlevel% neq 0 (
    echo ❌ Failed to create virtual environment
    pause
    exit /b 1
)
echo ✅ Virtual environment created successfully

REM Activate virtual environment
echo 🔧 Activating virtual environment...
call venv\Scripts\activate.bat

if %errorlevel% neq 0 (
    echo ❌ Failed to activate virtual environment
    pause
    exit /b 1
)
echo ✅ Virtual environment activated

REM Upgrade pip
echo 🔧 Upgrading pip...
python -m pip install --upgrade pip

REM Install requirements
echo 🔧 Installing Python dependencies...
pip install -r requirements.txt

if %errorlevel% neq 0 (
    echo ❌ Failed to install Python dependencies
    pause
    exit /b 1
)
echo ✅ Python dependencies installed successfully

REM Check if Flutter is installed
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  Flutter is not installed. Mobile app setup will be skipped.
    echo To install Flutter, visit: https://flutter.dev/docs/get-started/install
    set FLUTTER_AVAILABLE=false
) else (
    echo ✅ Flutter detected
    set FLUTTER_AVAILABLE=true
)

REM Setup Flutter app if available
if "%FLUTTER_AVAILABLE%"=="true" (
    echo 🔧 Setting up Flutter mobile app...
    cd nekoplant
    
    REM Get Flutter dependencies
    flutter pub get
    
    if %errorlevel% neq 0 (
        echo ❌ Failed to install Flutter dependencies
    ) else (
        echo ✅ Flutter dependencies installed successfully
    )
    
    cd ..
)

REM Create .env file template
echo 🔧 Creating environment file template...
(
echo # NekoPlant Environment Variables
echo # Copy this file to .env and fill in your values
echo.
echo # API Keys ^(if needed^)
echo GEMINI_API_KEY=your_gemini_api_key_here
echo.
echo # Model Paths
echo MODEL_PATH=trained_model.keras
echo TFLITE_MODEL_PATH=nekoplant/assets/model.tflite
echo.
echo # App Configuration
echo DEBUG_MODE=false
echo LOG_LEVEL=INFO
) > .env.template

echo ✅ Environment file template created ^(.env.template^)

REM Create run script
echo 🔧 Creating run script...
(
echo @echo off
echo REM NekoPlant Web App Runner
echo echo 🌿 Starting NekoPlant Web Application...
echo.
echo REM Check if virtual environment exists
echo if not exist "venv" ^(
echo     echo ❌ Virtual environment not found. Please run install.bat first.
echo     pause
echo     exit /b 1
echo ^)
echo.
echo REM Activate virtual environment
echo call venv\Scripts\activate.bat
echo.
echo REM Check if requirements are installed
echo pip show streamlit ^>nul 2^>^&1
echo if %%errorlevel%% neq 0 ^(
echo     echo ❌ Streamlit not found. Installing requirements...
echo     pip install -r requirements.txt
echo ^)
echo.
echo REM Run the application
echo echo 🚀 Launching Streamlit app...
echo streamlit run main.py
) > run_web.bat

echo ✅ Run script created ^(run_web.bat^)

REM Create mobile run script if Flutter is available
if "%FLUTTER_AVAILABLE%"=="true" (
    echo 🔧 Creating mobile app run script...
    (
    echo @echo off
    echo REM NekoPlant Mobile App Runner
    echo echo 🌿 Starting NekoPlant Mobile Application...
    echo.
    echo REM Check if we're in the right directory
    echo if not exist "nekoplant" ^(
    echo     echo ❌ nekoplant directory not found. Please run this from the project root.
    echo     pause
    echo     exit /b 1
    echo ^)
    echo.
    echo cd nekoplant
    echo.
    echo REM Check if Flutter is available
    echo flutter --version ^>nul 2^>^&1
    echo if %%errorlevel%% neq 0 ^(
    echo     echo ❌ Flutter not found. Please install Flutter first.
    echo     pause
    echo     exit /b 1
    echo ^)
    echo.
    echo REM Get dependencies
    echo echo 🔧 Getting Flutter dependencies...
    echo flutter pub get
    echo.
    echo REM Run the app
    echo echo 🚀 Launching Flutter app...
    echo flutter run
    ) > run_mobile.bat

    echo ✅ Mobile run script created ^(run_mobile.bat^)
)

REM Installation complete
echo.
echo 🎉 NekoPlant Installation Complete! 🎉
echo ======================================
echo.
echo 📱 To run the web application:
echo    run_web.bat
echo.
if "%FLUTTER_AVAILABLE%"=="true" (
    echo 📱 To run the mobile app:
    echo    run_mobile.bat
    echo.
)
echo 🔧 To activate the virtual environment manually:
echo    venv\Scripts\activate.bat
echo.
echo 📚 For more information, see README.md and DEVELOPMENT.md
echo.
echo 🌿 Happy coding! 🌿
echo.
pause 