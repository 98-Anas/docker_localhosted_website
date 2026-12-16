FROM python:3.13-alpine

RUN pip install --no-cache-dir uv==0.11.32

# Set the volume for persistent data storage
VOLUME /app/data

WORKDIR /app

# Install locked dependencies first so code changes reuse this layer
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-cache
ENV PATH="/app/.venv/bin:$PATH"

COPY . /app

# Labeling the image with metadata
LABEL "com.example.vendor"="Big Star Collectibles"
LABEL version="1.0"
LABEL description="The Big Star Collectibles Website \
using Alpine Python base image."

EXPOSE 5000
# gunicorn instead of Flask's development server, on the same port as before
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "app:app"]
