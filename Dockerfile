# Runs the full analysis (scripts only, no Jupyter) in a fixed environment.
FROM python:3.13-slim

# No display in the container: matplotlib writes to files only.
ENV MPLBACKEND=Agg \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Install dependencies first, so this layer is cached as long as
# requirements-lock.txt does not change.
COPY requirements-lock.txt .
RUN pip install --no-cache-dir -r requirements-lock.txt

# Code and data (see .dockerignore for what is left out).
COPY . .

CMD ["sh", "run_all.sh"]
