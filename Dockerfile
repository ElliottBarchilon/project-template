# =============================================================================
# Dockerfile
# Generic Python base — replace python:3.12-slim with your preferred version
# =============================================================================

# --- Base image --------------------------------------------------------------
# SWAP THIS LINE to change language/version:
#   Python:  python:3.12-slim
#   Node:    node:20-slim
FROM python:3.12-slim

# --- Working directory --------------------------------------------------------
WORKDIR /app

# --- System dependencies (add as needed) -------------------------------------
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# --- Python dependencies ------------------------------------------------------
# Copy requirements first — Docker caches this layer if requirements don't change
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# --- Application code ---------------------------------------------------------
COPY src/ ./src/

# --- Default command ----------------------------------------------------------
# SWAP THIS LINE to change what runs:
#   Web server:    CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000"]
#   Script:        CMD ["python", "src/main.py"]
#   Interactive:   CMD ["bash"]
CMD ["python", "src/main.py"]
