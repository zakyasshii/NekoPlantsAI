#!/bin/bash

# NekoPlant Installation Script
# This script automates the setup process for the NekoPlant project

echo "🌿 Welcome to NekoPlant Installation! 🌿"
echo "=========================================="

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.8+ first."
    echo "Visit: https://python.org/downloads/"
    exit 1
fi

# Check Python version
PYTHON_VERSION=$(python3 -c 'import sys; print(".".join(map(str, sys.version_info[:2])))')
echo "✅ Python $PYTHON_VERSION detected"

# Check if pip is installed
if ! command -v pip3 &> /dev/null; then
    echo "❌ pip3 is not installed. Please install pip first."
    exit 1
fi

echo "✅ pip3 detected"

# Create virtual environment
echo "🔧 Creating virtual environment..."
python3 -m venv venv

if [ $? -eq 0 ]; then
    echo "✅ Virtual environment created successfully"
else
    echo "❌ Failed to create virtual environment"
    exit 1
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

if [ $? -eq 0 ]; then
    echo "✅ Virtual environment activated"
else
    echo "❌ Failed to activate virtual environment"
    exit 1
fi

# Upgrade pip
echo "🔧 Upgrading pip..."
pip install --upgrade pip

# Install requirements
echo "🔧 Installing Python dependencies..."
pip install -r requirements.txt

if [ $? -eq 0 ]; then
    echo "✅ Python dependencies installed successfully"
else
    echo "❌ Failed to install Python dependencies"
    exit 1
fi

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "⚠️  Flutter is not installed. Mobile app setup will be skipped."
    echo "To install Flutter, visit: https://flutter.dev/docs/get-started/install"
    FLUTTER_AVAILABLE=false
else
    echo "✅ Flutter detected"
    FLUTTER_AVAILABLE=true
fi

# Setup Flutter app if available
if [ "$FLUTTER_AVAILABLE" = true ]; then
    echo "🔧 Setting up Flutter mobile app..."
    cd nekoplant
    
    # Get Flutter dependencies
    flutter pub get
    
    if [ $? -eq 0 ]; then
        echo "✅ Flutter dependencies installed successfully"
    else
        echo "❌ Failed to install Flutter dependencies"
    fi
    
    cd ..
fi

# Create .env file template
echo "🔧 Creating environment file template..."
cat > .env.template << EOF
# NekoPlant Environment Variables
# Copy this file to .env and fill in your values

# API Keys (if needed)
GEMINI_API_KEY=your_gemini_api_key_here

# Model Paths
MODEL_PATH=trained_model.keras
TFLITE_MODEL_PATH=nekoplant/assets/model.tflite

# App Configuration
DEBUG_MODE=false
LOG_LEVEL=INFO
EOF

echo "✅ Environment file template created (.env.template)"

# Create run script
echo "🔧 Creating run script..."
cat > run_web.sh << 'EOF'
#!/bin/bash

# NekoPlant Web App Runner
echo "🌿 Starting NekoPlant Web Application..."

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "❌ Virtual environment not found. Please run install.sh first."
    exit 1
fi

# Activate virtual environment
source venv/bin/activate

# Check if requirements are installed
if ! pip show streamlit &> /dev/null; then
    echo "❌ Streamlit not found. Installing requirements..."
    pip install -r requirements.txt
fi

# Run the application
echo "🚀 Launching Streamlit app..."
streamlit run main.py
EOF

chmod +x run_web.sh
echo "✅ Run script created (run_web.sh)"

# Create mobile run script if Flutter is available
if [ "$FLUTTER_AVAILABLE" = true ]; then
    echo "🔧 Creating mobile app run script..."
    cat > run_mobile.sh << 'EOF'
#!/bin/bash

# NekoPlant Mobile App Runner
echo "🌿 Starting NekoPlant Mobile Application..."

# Check if we're in the right directory
if [ ! -d "nekoplant" ]; then
    echo "❌ nekoplant directory not found. Please run this from the project root."
    exit 1
fi

cd nekoplant

# Check if Flutter is available
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter not found. Please install Flutter first."
    exit 1
fi

# Get dependencies
echo "🔧 Getting Flutter dependencies..."
flutter pub get

# Run the app
echo "🚀 Launching Flutter app..."
flutter run
EOF

    chmod +x run_mobile.sh
    echo "✅ Mobile run script created (run_mobile.sh)"
fi

# Installation complete
echo ""
echo "🎉 NekoPlant Installation Complete! 🎉"
echo "======================================"
echo ""
echo "📱 To run the web application:"
echo "   ./run_web.sh"
echo ""
if [ "$FLUTTER_AVAILABLE" = true ]; then
    echo "📱 To run the mobile app:"
    echo "   ./run_mobile.sh"
    echo ""
fi
echo "🔧 To activate the virtual environment manually:"
echo "   source venv/bin/activate"
echo ""
echo "📚 For more information, see README.md and DEVELOPMENT.md"
echo ""
echo "🌿 Happy coding! 🌿" 