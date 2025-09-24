# Use official Python image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies for mysqlclient
RUN apt-get update && \
    apt-get install -y gcc python3-dev default-libmysqlclient-dev build-essential pkg-config && \
    apt-get clean

# Copy requirements first for caching
COPY app/requirements.txt .

# Upgrade pip and install Python dependencies
RUN pip install --upgrade pip
RUN pip install -r requirements.txt

# Copy the rest of the app
COPY app/ .

# Expose port 5000
EXPOSE 5000

# Run Flask app
CMD ["python", "app.py"]

