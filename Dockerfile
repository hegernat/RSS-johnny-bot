FROM python:3.13-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY johnny.py .
COPY assets ./assets

RUN useradd --create-home --uid 1000 johnny \
    && chown -R johnny:johnny /app

USER johnny

CMD ["python", "johnny.py"]