FROM python:3.12-slim

WORKDIR /app

# Install dependencies first so this layer is cached until requirements change
COPY requirements.txt . 
COPY server.py .
RUN pip install --no-cache-dir -r requirements.txt 

# Run as a non-root user
RUN useradd --create-home appuser
USER appuser

ENV PYTHONWARNINGS="ignore"
ENV PORT=8000
EXPOSE 8000

CMD ["python", "server.py"]
