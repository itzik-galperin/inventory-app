# Use an official Python slim image for a small footprint
FROM python:3.11-slim

# Prevent Python from writing .pyc files and enable unbuffered logging
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Set the working directory
WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY . .

# Expose the production port
EXPOSE 8080

# Use Gunicorn to serve the application
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]