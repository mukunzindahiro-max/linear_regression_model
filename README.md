# Hypertension BP Predictor

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)

## Mission & Problem

Hypertension is one of the leading causes of death in Sub-Saharan Africa, yet it remains heavily underdiagnosed due to limited healthcare infrastructure. This project uses a Linear Regression model trained on clinical and lifestyle data (age, BMI, cholesterol, smoking, diabetes, etc.) to predict a patient's systolic blood pressure. By identifying high-risk individuals early, healthcare workers can intervene before complications like stroke or heart failure occur.

## Dataset

- **Source:** [African Hypertension & CVD Dataset](https://huggingface.co/datasets/electricsheepafrica/african-hypertension-cvd-dataset)
- **Volume:** 10,000 rows | **Features:** 25 (15 used for prediction)

## Live API

| | URL |
|---|---|
| **Base URL** | https://hypertension-bp-api.onrender.com/ |
| **Swagger UI** | https://hypertension-bp-api.onrender.com/swagger-docs |

### Endpoints

- `POST /predict` — Takes patient data as JSON and returns predicted systolic BP (mmHg) with a status label (Normal, Elevated, Stage 1, Stage 2, or Crisis).
- `POST /retrain` — Upload a new CSV to retrain the model in production without redeployment.

### Example `POST /predict` JSON

Use this in Swagger or any HTTP client (`sex`: 0 = Female, 1 = Male; `residence`: 0 = Rural, 1 = Urban; boolean-style fields: 0 = No, 1 = Yes; `hypertension_status`: 0 = Hypertensive, 1 = Normal).

```json
{
  "age": 73,
  "sex": 1,
  "residence": 1,
  "bmi": 38,
  "family_history_hypertension": 1,
  "diabetes": 1,
  "smoking": 1,
  "alcohol_heavy": 0,
  "physically_active": 0,
  "high_salt_diet": 1,
  "hypertension_status": 0,
  "total_cholesterol_mg_dl": 260,
  "ldl_mg_dl": 165,
  "hdl_mg_dl": 35,
  "creatinine_mg_dl": 1.8
}
```

## Demo Video

[Watch the demo on YouTube](https://youtu.be/fAmBWskDiw4?si=TDaGO4Vs5efNlUsm)

## How to Run the Mobile App

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or later)
- A physical device connected via USB **or** an emulator/simulator running
- Run `flutter doctor` to verify your setup

### Steps

```bash
# 1. Clone the repository
git clone https://github.com/Mukunzijames/linear_regression_model.git
cd linear_regression_model/summative/flutterapp

# 2. Install dependencies
flutter pub get

# 3. Run on a connected device or emulator
flutter run
```

The app connects to the live API at `https://hypertension-bp-api.onrender.com` — no local server setup needed.

## Project Structure

```
linear_regression_model/
├── README.md
└── summative/
    ├── API/
    │   ├── app.py                 # FastAPI application
    │   ├── model_input.py         # Pydantic schemas
    │   └── requirements.txt       # Python dependencies
    ├── flutterapp/                # Flutter mobile app
    │   └── lib/
    │       ├── main.dart
    │       ├── screens/
    │       │   ├── welcome_screen.dart
    │       │   └── prediction_screen.dart
    │       └── providers/
    │           └── prediction_provider.dart
    └── linear_regression/
        ├── African_Hypertension_regression.ipynb
        └── model/
            ├── best_model.pkl
            ├── feature_cols.pkl
            └── scaler.pkl
```
