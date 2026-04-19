# Use the official Python image from Docker Hub.
FROM python:3.9-slim

# Set the working directory inside the container.
WORKDIR /app

# Copy the requirements file into the container first to leverage caching.
COPY requirements.txt .

# Install the Python dependencies.
RUN pip install --no-cache-dir -r requirements.txt

# Copy all application code, including the backend and frontend HTML.
COPY backend/ backend/
COPY frontend/ frontend/

# Expose the port on which the application will listen.
EXPOSE 5000

# Set the command to run the monolithic application.
CMD ["python", "backend/app.py"]
