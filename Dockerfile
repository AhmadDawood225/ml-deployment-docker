# Multi-stage Docker build for ML model deployment

# Stage 1: Builder
FROM python:3.9-slim as builder

WORKDIR /app

# Install build dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy and install Python dependencies
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

# Stage 2: Runtime
FROM python:3.9-slim

# Create non-root user
RUN useradd -m -u 1000 modeluser

WORKDIR /app

# Copy installed packages from builder
COPY --from=builder /root/.local /home/modeluser/.local

# Copy application code
COPY app/ ./app/
COPY models/ ./models/

# Set ownership
RUN chown -R modeluser:modeluser /app

# Switch to non-root user
USER modeluser

# Add local bin to PATH
ENV PATH=/home/modeluser/.local/bin:$PATH

# Expose port
EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8000/health')"

# Run the application
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
