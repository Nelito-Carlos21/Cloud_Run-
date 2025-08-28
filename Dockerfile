# Use the official lightweight Python image.
FROM python:3.11-slim

# Set workdir and copy files
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

# Default port for Cloud Run
ENV PORT=8080

# Run the application
CMD ["gunicorn", "-b", "0.0.0.0:8080", "app:app", "--workers=2"] 
