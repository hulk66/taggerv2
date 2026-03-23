FROM python:3.13-slim

# Install exiftool and libheif for pillow-heif
RUN apt-get update && apt-get install -y --no-install-recommends \
    exiftool \
    libheif-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY *.py ./
# COPY config.yaml .

EXPOSE 8000

CMD ["python", "main.py"]
