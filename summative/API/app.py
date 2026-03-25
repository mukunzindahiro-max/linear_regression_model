import os
from fastapi import FastAPI, File, UploadFile, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from model_input import PatientInput, PredictionOutput
import joblib
import numpy as np
import pandas as pd
from io import StringIO
from sklearn.preprocessing import LabelEncoder, StandardScaler
from sklearn.linear_model import SGDRegressor
from sklearn.model_selection import train_test_split
from sklearn.metrics import mean_squared_error, r2_score

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
MODEL_DIR = os.path.join(BASE_DIR, "..", "linear_regression", "model")

model = joblib.load(os.path.join(MODEL_DIR, "best_model.pkl"))
scaler = joblib.load(os.path.join(MODEL_DIR, "scaler.pkl"))
feature_cols = joblib.load(os.path.join(MODEL_DIR, "feature_cols.pkl"))

app = FastAPI(
    title="Hypertension BP Prediction API",
    description="Predicts systolic blood pressure (mmHg) using clinical and lifestyle risk factors from the African Hypertension & CVD dataset.",
    docs_url="/swagger-docs",
)


from fastapi.responses import RedirectResponse


@app.get("/", include_in_schema=False)
def root():
    return RedirectResponse(url="/swagger-docs")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.post("/predict", response_model=PredictionOutput)
def predict(data: PatientInput):
    input_data = np.array([[
        data.age, data.sex, data.residence, data.bmi,
        data.family_history_hypertension, data.diabetes, data.smoking,
        data.alcohol_heavy, data.physically_active, data.high_salt_diet,
        data.hypertension_status, data.total_cholesterol_mg_dl,
        data.ldl_mg_dl, data.hdl_mg_dl, data.creatinine_mg_dl,
    ]])

    input_scaled = scaler.transform(input_data)
    prediction = model.predict(input_scaled)[0]
    bp = round(prediction, 1)

    if bp >= 180:
        status = "Abnormal - Hypertensive Crisis"
    elif bp >= 140:
        status = "Abnormal - High Blood Pressure Stage 2"
    elif bp >= 130:
        status = "Abnormal - High Blood Pressure Stage 1"
    elif bp >= 120:
        status = "Abnormal - Elevated"
    else:
        status = "Normal"

    return PredictionOutput(predicted_systolic_blood_pressure_mmHg=bp, status=status)


@app.post("/retrain")
async def retrain(file: UploadFile = File(...)):
    global model, scaler, feature_cols

    if not file.filename.endswith(".csv"):
        raise HTTPException(status_code=400, detail="Only CSV files are accepted.")

    try:
        contents = await file.read()
        df = pd.read_csv(StringIO(contents.decode("utf-8")))

        if "systolic_bp_mmhg" not in df.columns:
            raise HTTPException(status_code=400, detail="CSV must contain 'systolic_bp_mmhg' column.")

        cols_to_drop = [
            "patient_id", "diastolic_bp_mmhg", "bp_controlled",
            "medication_adherence", "cvd_risk_score", "heart_rate_bpm",
            "treatment_type", "education_level", "income_level",
            "stroke_history", "myocardial_infarction", "heart_failure",
        ]
        df = df.drop(columns=[c for c in cols_to_drop if c in df.columns])

        sex_map = {"Female": 0, "Male": 1}
        residence_map = {"Rural": 0, "Urban": 1}
        hypertension_map = {"Hypertensive": 0, "Normal": 1}

        if df["sex"].dtype == "object":
            df["sex"] = df["sex"].map(sex_map)
        if df["residence"].dtype == "object":
            df["residence"] = df["residence"].map(residence_map)
        if df["hypertension_status"].dtype == "object":
            df["hypertension_status"] = df["hypertension_status"].map(hypertension_map)

        bool_cols = ["family_history_hypertension", "diabetes", "smoking",
                     "alcohol_heavy", "physically_active", "high_salt_diet"]
        for col in bool_cols:
            if col in df.columns:
                df[col] = df[col].astype(int)

        new_feature_cols = [
            "age", "sex", "residence", "bmi", "family_history_hypertension",
            "diabetes", "smoking", "alcohol_heavy", "physically_active",
            "high_salt_diet", "hypertension_status", "total_cholesterol_mg_dl",
            "ldl_mg_dl", "hdl_mg_dl", "creatinine_mg_dl",
        ]

        X = df[new_feature_cols]
        y = df["systolic_bp_mmhg"]

        X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

        new_scaler = StandardScaler()
        X_train_scaled = new_scaler.fit_transform(X_train)
        X_test_scaled = new_scaler.transform(X_test)

        sgd = SGDRegressor(max_iter=1, warm_start=True, learning_rate="constant",
                           eta0=0.001, random_state=42, tol=None)
        for _ in range(100):
            sgd.fit(X_train_scaled, y_train)

        preds = sgd.predict(X_test_scaled)
        r2 = round(r2_score(y_test, preds), 4)
        rmse = round(float(np.sqrt(mean_squared_error(y_test, preds))), 2)

        joblib.dump(sgd, os.path.join(MODEL_DIR, "best_model.pkl"))
        joblib.dump(new_scaler, os.path.join(MODEL_DIR, "scaler.pkl"))
        joblib.dump(new_feature_cols, os.path.join(MODEL_DIR, "feature_cols.pkl"))

        model = sgd
        scaler = new_scaler
        feature_cols = new_feature_cols

        return {"message": "Model retrained successfully", "r2_score": r2, "rmse": rmse, "samples_used": len(df)}

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


if __name__ == "__main__":
    import uvicorn
    uvicorn.run("app:app", host="0.0.0.0", port=8000, reload=True)
