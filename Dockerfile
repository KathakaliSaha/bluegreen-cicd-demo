# Use official Python base image
FROM python:3.10-slim

WORKDIR /app

# Copy only requirements first (if exists)
COPY app/requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy all application code
COPY app/ .

# Set port (if your app runs on 5000)
ENV PORT=5000
EXPOSE 5000

# Run the app
CMD ["python", "main.py"]