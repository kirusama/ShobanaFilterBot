FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends git build-essential && rm -rf /var/lib/apt/lists/*
COPY . /app/
RUN pip install --upgrade pip && pip install --no-cache-dir -r requirements.txt
CMD ["python3", "bot.py"]
