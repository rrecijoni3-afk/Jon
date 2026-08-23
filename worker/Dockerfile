FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

FROM python:3.11-slim
WORKDIR /app

RUN groupadd -g 10001 appuser && useradd -u 10001 -g appuser appuser
COPY --from=builder /root/.local /home/appuser/.local
COPY worker.py .

ENV PATH=/home/appuser/.local/bin:$PATH
USER 10001

CMD ["python", "worker.py"]psycopg2-binary==2.9.9
