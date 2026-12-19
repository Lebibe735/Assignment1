
FROM python:3.12-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

RUN groupadd --system app && useradd --system --gid app app

COPY --chown=app:app app/ ./app/

USER app

CMD ["python", "-m", "app.main"]
