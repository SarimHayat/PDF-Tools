FROM python:3.12-slim

# LibreOffice Impress + fonts that match what PowerPoint decks usually use.
# fonts-crosextra-carlito = Calibri metric clone, fonts-liberation = Arial/Times,
# fonts-crosextra-caladea = Cambria clone.
RUN apt-get update && apt-get install -y --no-install-recommends \
        libreoffice-impress libreoffice-java-common default-jre-headless \
        fonts-crosextra-carlito fonts-crosextra-caladea fonts-liberation \
        fonts-dejavu fonts-noto-core fonts-noto-cjk fonts-noto-color-emoji \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /srv
COPY requirements.txt requirements-extra.txt ./
RUN pip install --no-cache-dir -r requirements.txt -r requirements-extra.txt
COPY app ./app

# Run as non-root
RUN useradd -m runner
USER runner
ENV HOME=/home/runner

EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
