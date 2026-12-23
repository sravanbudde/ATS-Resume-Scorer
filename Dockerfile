FROM python:3.11-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Install Linux libraries required by backend dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libmagic1 \
    libcairo2 \
    libpango-1.0-0 \
    libpangoft2-1.0-0 \
    libpangocairo-1.0-0 \
    libgdk-pixbuf-2.0-0 \
    libffi8 \
    shared-mime-info \
    fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*

# Install backend Python dependencies
COPY backend/requirements.txt ./requirements.txt

FROM python:3.11-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Use the locally downloaded Sentence Transformer model
ENV SENTENCE_TRANSFORMER_MODEL=/app/models/all-MiniLM-L6-v2

# Install Linux libraries required by backend dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libmagic1 \
    libcairo2 \
    libpango-1.0-0 \
    libpangoft2-1.0-0 \
    libpangocairo-1.0-0 \
    libgdk-pixbuf-2.0-0 \
    libffi8 \
    shared-mime-info \
    fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*

# Install backend Python dependencies
COPY backend/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Install locally downloaded spaCy models
COPY en_core_web_md-3.8.0-py3-none-any.whl /tmp/
COPY en_core_web_sm-3.8.0-py3-none-any.whl /tmp/

RUN pip install --no-cache-dir \
    /tmp/en_core_web_md-3.8.0-py3-none-any.whl \
    /tmp/en_core_web_sm-3.8.0-py3-none-any.whl \
    && rm -f /tmp/en_core_web_*.whl

# Copy Sentence Transformer model
COPY models/all-MiniLM-L6-v2 ./models/all-MiniLM-L6-v2

# Copy backend application
COPY backend ./backend

EXPOSE 8000

CMD ["uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "8000"]

sed -i '' '/ENV PYTHONUNBUFFERED=1/a\
ENV SENTENCE_TRANSFORMER_MODEL=/app/models/all-MiniLM-L6-v2
' Dockerfile

CMD ["sh", "-c", "uvicorn backend.main:app --host 0.0.0.0 --port ${PORT:-8000}"]
