# Use Python 3.12 base image
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Copy project files
COPY . .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Expose port (Render uses 10000 internally)
EXPOSE 10000

# Start Gunicorn (Render expects your app to bind $PORT)
CMD gunicorn app:app --bind 0.0.0.0:$PORT
