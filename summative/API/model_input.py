from pydantic import BaseModel, Field


class PatientInput(BaseModel):
    age: float = Field(..., ge=1, le=120, description="Patient age in years")
    sex: int = Field(..., ge=0, le=1, description="0 = Female, 1 = Male")
    residence: int = Field(..., ge=0, le=1, description="0 = Rural, 1 = Urban")
    bmi: float = Field(..., ge=10.0, le=60.0, description="Body Mass Index")
    family_history_hypertension: int = Field(..., ge=0, le=1, description="0 = No, 1 = Yes")
    diabetes: int = Field(..., ge=0, le=1, description="0 = No, 1 = Yes")
    smoking: int = Field(..., ge=0, le=1, description="0 = No, 1 = Yes")
    alcohol_heavy: int = Field(..., ge=0, le=1, description="0 = No, 1 = Yes")
    physically_active: int = Field(..., ge=0, le=1, description="0 = No, 1 = Yes")
    high_salt_diet: int = Field(..., ge=0, le=1, description="0 = No, 1 = Yes")
    hypertension_status: int = Field(..., ge=0, le=1, description="0 = Hypertensive, 1 = Normal")
    total_cholesterol_mg_dl: float = Field(..., ge=50.0, le=400.0, description="Total cholesterol (mg/dL)")
    ldl_mg_dl: float = Field(..., ge=20.0, le=300.0, description="LDL cholesterol (mg/dL)")
    hdl_mg_dl: float = Field(..., ge=10.0, le=100.0, description="HDL cholesterol (mg/dL)")
    creatinine_mg_dl: float = Field(..., ge=0.1, le=15.0, description="Creatinine (mg/dL)")


class PredictionOutput(BaseModel):
    predicted_systolic_blood_pressure_mmHg: float
    status: str
