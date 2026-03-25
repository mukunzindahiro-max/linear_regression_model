# African Hypertension - Systolic Blood Pressure Prediction

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)

## Mission

To support healthcare systems in Sub-Saharan Africa by predicting systolic blood pressure in patients using clinical and lifestyle risk factors.

## Problem

Hypertension is underdiagnosed across Africa due to limited diagnostic infrastructure. A regression model trained on patient data including BMI, age, cholesterol, diabetes status, and smoking habits can help clinicians identify high-risk patients early and prioritize care before complications like stroke or heart failure occur.

## Dataset

- **Source:** [African Hypertension & CVD Dataset](https://huggingface.co/datasets/electricsheepafrica/african-hypertension-cvd-dataset)
- **Rows:** 10,000 | **Features:** 25

## Project Structure

```
linear_regression_model/
├── README.md
└── summative/
    ├── API/                          # FastAPI for serving predictions
    │   ├── app.py                    # Main API application
    │   ├── model_input.py            # Pydantic input/output schemas
    │   └── requirements.txt          # Python dependencies
    ├── flutterapp/                   # Flutter frontend application
    └── linear_regression/
        ├── African_Hypertension_regression.ipynb   # Model training notebook
        └── model/
            ├── best_model.pkl        # Trained regression model
            ├── feature_cols.pkl      # Feature column names
            └── scaler.pkl            # Fitted StandardScaler
```

## How to Run

### 1. Jupyter Notebook (Model Training)

```bash
# Clone the repository
git clone https://github.com/Mukunzijames/linear_regression_model.git
cd linear_regression_model

# Create a virtual environment and activate it
python -m venv venv
source venv/bin/activate        # On Windows: venv\Scripts\activate

# Install dependencies
pip install numpy pandas matplotlib seaborn scikit-learn joblib datasets

# Launch the notebook
jupyter notebook summative/linear_regression/African_Hypertension_regression.ipynb
```

### 2. FastAPI

```bash
cd summative/API

# Install dependencies
pip install -r requirements.txt

# Run the API server
uvicorn app:app --host 0.0.0.0 --port 8000 --reload
```

The API will be available at `http://127.0.0.1:8000`.  
Swagger UI docs at `http://127.0.0.1:8000/docs`.

### 3. Flutter App

```bash
cd summative/flutterapp

# Get dependencies
flutter pub get

# Run the app
flutter run
```