# ── Build Stage ──────────────────────────────────────────────
FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

# ── Runtime Stage ────────────────────────────────────────────
FROM python:3.11-slim
WORKDIR /app

# Non-root user for security
RUN addgroup --system omnicart && adduser --system --group omnicart

COPY --from=builder /root/.local /root/.local
COPY src/ ./src/

ENV PATH=/root/.local/bin:/home/claude/.npm-global/bin:/home/claude/.local/bin:/root/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ENV PORT=8005
ENV ENV=production

USER omnicart

EXPOSE 8005

HEALTHCHECK --interval=30s --timeout=10s --start-period=10s --retries=3   CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8005/health')"

CMD ["gunicorn", "--bind", "0.0.0.0:8005", "--workers", "4", "--timeout", "120", "--access-logfile", "-", "src.app:create_app()"]
