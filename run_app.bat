@echo off
call .venv\Scripts\activate

if not exist data\Loan_data.csv (
    echo Data file not found — downloading...
    python download_data.py
)

if not exist model.pkl (
    echo Model not found — training model (this may take a while)...
    python train_model_repo.py
)

echo Starting Streamlit app...
streamlit run app.py