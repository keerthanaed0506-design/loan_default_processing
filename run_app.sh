#!/usr/bin/env bash
source .venv/bin/activate

if [ ! -f data/Loan_data.csv ]; then
  echo "Data file not found — downloading..."
  python download_data.py
fi

if [ ! -f model.pkl ]; then
  echo "Model not found — training model (this may take a while)..."
  python train_model_repo.py
fi

echo "Starting Streamlit app..."
streamlit run app.py