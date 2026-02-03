# Use an official Python runtime as a parent image
FROM python:3.11-slim

# Set the working directory in the container
WORKDIR /app

# Copy the requirements file into the container
COPY docker/backend-requirements.txt .

# Install any needed packages specified in requirements.txt
RUN pip install --no-cache-dir -r backend-requirements.txt

# Copy the backend application code into the container
COPY ../backend/src ./src

# Make port available to the world outside this container
EXPOSE 8000

# Define environment variable
ENV PYTHONUNBUFFERED=1

# Run the backend application when the container launches
CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000"]