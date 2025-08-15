FROM python:3.11-slim

# System deps for Pillow (JPEG/PNG/TIFF), OCR, and PDF tooling
RUN apt-get update && apt-get install -y --no-install-recommends \
    tesseract-ocr \
    libjpeg62-turbo \
    zlib1g \
    libtiff5 \
    libopenjp2-7 \
    libpng16-16 \
    poppler-utils \
    && rm -rf /var/lib/apt/lists/*

ENV PYTHONUNBUFFERED=1
WORKDIR /app
COPY . /app

# Python deps + gunicorn
RUN pip install --no-cache-dir -r requirements.txt && \
    pip install --no-cache-dir gunicorn

# Render sets $PORT; enable debug logs to surface boot errors
ENV PORT=10000
CMD exec gunicorn app:app --bind 0.0.0.0:${PORT} --workers 2 --threads 4 --timeout 120 --log-level debug
