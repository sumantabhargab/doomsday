#!/usr/bin/env bash
# 4 | Build and run Flask
# Read line by line. Start in DevOps_Labs. Stop if a command fails.
cd Experiment4 || exit 1
ls -a
# Check the filenames. Write the seven instructions in Dockerfile.
# In this practice folder, nano opens the completed example.
cat requirements.txt
nano Dockerfile
# Save with Ctrl+O, Enter, Ctrl+X. Check the capital D and no extension.
cat Dockerfile

# Build from the current folder. Remember the final dot.
docker build -t webapp-image .
docker images

# -d runs in the background. Ports go HOST:CONTAINER.
docker run -d -p 5000:5000 --name webapp-container webapp-image
docker ps
# Wait for Flask to start. Expect Hello from Flask v1.
curl http://localhost:5000

# After showing the output, free port 5000 before Experiment 6.
# docker stop webapp-container
# docker rm webapp-container
