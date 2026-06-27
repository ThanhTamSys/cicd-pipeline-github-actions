# Build Stage
FROM python:3.12-slim AS builder
WORKDIR /app
COPY app/requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

# Production Stage
FROM python:3.12-slim
WORKDIR /app

# Non-root user setup
RUN groupadd -g 999 appuser && \
    useradd -r -u 999 -g appuser appuser
USER appuser

# Copy packages and app files
COPY --from=builder /root/.local /home/appuser/.local
COPY app/main.py .

ENV PATH=/home/appuser/.local/bin:$PATH
ENV PORT=8000

EXPOSE 8000

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "main:app"]
