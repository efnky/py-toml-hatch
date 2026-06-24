FROM python:3.11-slim AS builder
WORKDIR /app
COPY pyproject.toml ./
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir .

FROM python:3.11-slim AS runner
ENV PYTHONUNBUFFERED=1
ENV PORT=8000
WORKDIR /app
RUN useradd -u 1001 -m nonroot
COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --from=builder /usr/local/bin/uvicorn /usr/local/bin/uvicorn
COPY main.py ./
EXPOSE 8000
USER nonroot
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]