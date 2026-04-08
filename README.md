# Hypertension Blood pressure predictor

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)

## Mission and problem Statement

High Blood pressure is one of the pressing causes of death across sub-saharan Africa, yet majority of patient living with it without knowing because healthcare system lack the tools to catch this issue early . this project Hypertension blood pressure predictor Build machine learning model that uses patient information such as age , BMI ,smoking habits, diabet  status and cholestrol levels to predict systolic bloob pressure . the main purpose of Hypertension Blood pressure predictor is to flag high-risk patients before they develop serious condition  like heartfailure and stroke , giving healthcare servicecare providers chance to step in early and and prevent worst outcomes

## Dataset from hugging face

[https://huggingface.co/datasets/electricsheepafrica/african-hypertension-cvd-dataset
](https://huggingface.co/datasets/electricsheepafrica/african-hypertension-cvd-dataset)

## Live API

| | URL |
|---|---|
| **Server Base Url** | https://hypertension-bp-api.onrender.com/ |
| **Swagger UI documentation ** | https://hypertension-bp-api.onrender.com/swagger-docs |

### Endpoints

- `POST /predict` — Takes patient data as JSON and returns predicted systolic BP (mmHg) with a status label (Normal, Elevated, Stage 1, Stage 2, or Crisis).
- `POST /retrain` — Upload a new CSV to retrain the model on deployed link.

### Example of JSON data to use `POST /predict` API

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

[watch the demo video on YouTube](https://youtu.be/fAmBWskDiw4?si=TDaGO4Vs5efNlUsm)

## How to Run the Mobile App

### Instructions

- A Physical device connected  via USB especially on IOS and on Android run this Flutter build apk --release to be able to run on your physical device **or** an emulator and simulator running 
- Run `flutter doctor ` just to verify if your setup is completed or working

### Steps

```bash
# 1. clone the repository

https://github.com/Mukunzijames/linear_regression_model

cd linear_regression_model/summative/flutterapp

# 2. Install dependencies
flutter pub get

# 3. Run on a connected device or emulator
flutter run
```

The Hypetension Blood Pressure predictor app is connected  to the live API at `https://hypertension-bp-api.onrender.com` — no local server setup is needed here.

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
