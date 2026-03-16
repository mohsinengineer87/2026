#!/bin/bash

# PASTA Scalability App - Quick Start Script
# This script will install dependencies and launch the app

echo "============================================"
echo "PASTA Scalability Research Tool - Setup"
echo "============================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.8+ first."
    exit 1
fi

echo "✓ Python detected: $(python3 --version)"
echo ""

# Check if pip is installed
if ! command -v pip3 &> /dev/null; then
    echo "❌ pip is not installed. Please install pip first."
    exit 1
fi

echo "✓ pip detected"
echo ""

# Install dependencies
echo "📦 Installing required packages..."
echo "This may take a few minutes..."
echo ""

pip3 install -r requirements.txt

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ All dependencies installed successfully!"
    echo ""
    echo "🚀 Launching PASTA Scalability App..."
    echo "The app will open in your default browser at http://localhost:8501"
    echo ""
    echo "Press Ctrl+C to stop the app"
    echo ""
    streamlit run pasta_scalability_app.py
else
    echo ""
    echo "❌ Installation failed. Please check the error messages above."
    echo ""
    echo "Manual installation:"
    echo "  pip3 install streamlit plotly pandas numpy scikit-learn"
    echo "  streamlit run pasta_scalability_app.py"
    exit 1
fi
