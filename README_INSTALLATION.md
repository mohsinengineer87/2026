# PASTA Scalability Streamlit App - Setup Instructions

## 🔧 How to Fix the ModuleNotFoundError

### Option 1: Local Installation (Recommended)

1. **Install the required packages:**
   ```bash
   pip install -r requirements.txt
   ```

2. **Run the app:**
   ```bash
   streamlit run pasta_scalability_app.py
   ```

### Option 2: Streamlit Cloud Deployment

If you're deploying to Streamlit Cloud:

1. **Upload both files to your GitHub repository:**
   - `pasta_scalability_app.py`
   - `requirements.txt`

2. **Deploy from Streamlit Cloud:**
   - Go to https://share.streamlit.io
   - Connect your GitHub repository
   - Streamlit will automatically detect and install the dependencies from `requirements.txt`

### Option 3: Quick Install (All-in-One Command)

```bash
pip install streamlit plotly pandas numpy scikit-learn
streamlit run pasta_scalability_app.py
```

## 📦 Required Packages

The app requires the following Python packages:

- **streamlit** >= 1.28.0 - Web framework for the app
- **plotly** >= 5.17.0 - Interactive charts and visualizations
- **pandas** >= 2.0.0 - Data manipulation
- **numpy** >= 1.24.0 - Numerical computations
- **scikit-learn** >= 1.3.0 - Machine learning metrics

## ✅ Verification

To verify the installation worked:

```bash
python -c "import streamlit, plotly, pandas, numpy, sklearn; print('All dependencies installed successfully!')"
```

## 🚀 Running the App

Once dependencies are installed:

```bash
streamlit run pasta_scalability_app.py
```

The app will open in your default browser at `http://localhost:8501`

## 🐛 Troubleshooting

**If you still get errors:**

1. **Update pip:**
   ```bash
   pip install --upgrade pip
   ```

2. **Install in a virtual environment:**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   pip install -r requirements.txt
   streamlit run pasta_scalability_app.py
   ```

3. **Check Python version:**
   - Requires Python 3.8 or higher
   - Check with: `python --version`

## 📝 Notes

- This app is designed for academic/research purposes
- All interactive charts update live as you adjust parameters
- You can export configurations as JSON for reproducibility
- The app includes 8 tabs covering different aspects of PASTA scalability analysis

## 📧 Support

If you encounter any issues, make sure:
- Python version is 3.8+
- All packages in requirements.txt are installed
- No conflicting package versions

## 🎓 For Your Research Paper

When citing this tool in your IEEE Access paper, mention:
- Interactive research tool for PASTA scalability quantification
- Implements the effort model with configurable parameters
- Supports reproducible experiments via JSON export
