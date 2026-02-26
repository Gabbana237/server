FROM python:3.11-slim

WORKDIR /app

RUN pip install mlflow psycopg2-binary

RUN mkdir -p /app/mlruns

EXPOSE 5000

CMD mlflow server \
    --host 0.0.0.0 \
    --port $PORT \
    --backend-store-uri $DATABASE_URL \
    --default-artifact-root /app/mlruns \
    --serve-artifacts
