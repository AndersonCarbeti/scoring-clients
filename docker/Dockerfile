FROM python:3.12-slim

WORKDIR /app

# Copy API
COPY api /app

# Copy model artifacts and data samples
COPY artifacts /app/artifacts
COPY data/samples /app/data/samples

# Install deps
RUN pip install --no-cache-dir -r requirements.txt

# Env defaults
ENV LOCAL_MODEL_PATH=/app/artifacts/model_champion \
    INPUT_COLUMNS_PATH=/app/data/input_columns.json \
    CLIENTS_CSV_PATH=/app/data/samples/echantillon_clients.csv \
    CLIENT_ID_COL=SK_ID_CURR \
    THRESHOLD=0.402 \
    FN_COST=10 \
    FP_COST=1

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
