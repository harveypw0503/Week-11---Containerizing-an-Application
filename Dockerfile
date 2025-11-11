# 1. Use a small Python image from Docker Hub
FROM python:3.11-slim

# 2. Set the "working directory" inside the container
WORKDIR /app

# 3. Copy the requirements file into the container
COPY requirements.txt .

# 4. Install dependencies inside the container
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy everything else (like app.py)
COPY . .

# 6. Open port 5000 (Flask runs here)
EXPOSE 5000

# 7. Command to start the Flask app
CMD ["python", "app.py"]