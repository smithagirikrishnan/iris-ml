FROM python:3.11-slim

WORKDIR /app

COPY . /app

RUN pip install --upgrade pip \
    && pip install numpy pandas scikit-learn flask joblib

EXPOSE 8080

CMD ["python", "app.py"]
