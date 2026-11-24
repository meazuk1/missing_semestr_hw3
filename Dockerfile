FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PORT=8000

WORKDIR /app

# Сначала зависимости — этот слой кешируется, пока не изменится requirements.txt
COPY app/requirements.txt .
RUN pip install -r requirements.txt

COPY app/app.py .

# Непривилегированный пользователь; /data — для SQLite (уровни 4–6)
RUN groupadd --system --gid 10001 app \
    && useradd --system --uid 10001 --gid app --no-create-home app \
    && mkdir -p /data \
    && chown app:app /data

USER 10001:10001

EXPOSE 8000

# В slim-образе нет curl, поэтому healthcheck на стандартной библиотеке Python
HEALTHCHECK --interval=5s --timeout=3s --start-period=5s --retries=5 \
    CMD python -c "import os, urllib.request; urllib.request.urlopen(f'http://127.0.0.1:{os.environ.get(\"PORT\", \"8000\")}/healthz', timeout=2)" || exit 1

CMD ["python", "app.py"]
