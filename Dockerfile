FROM python:3.11-slim

WORKDIR /app

# Install build/runtime dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy app
COPY . .

ENV PORT=8080
EXPOSE 8080

CMD ["python", "app.py"]
