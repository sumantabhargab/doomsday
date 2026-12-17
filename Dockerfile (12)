# 1. Start with lightweight Python.
FROM python:3.12-slim
# 2. All relative destinations below use /app inside the image.
WORKDIR /app
# 3. Copy the package list first so installs can be cached.
COPY requirements.txt .
# 4. RUN installs packages while building the image.
RUN pip install --no-cache-dir -r requirements.txt
# 5. Copy the Flask program.
COPY app.py .
# 6. Document the container port. Publish it with -p or Compose.
EXPOSE 5000
# 7. CMD starts the program when the container runs.
CMD ["python", "app.py"]
