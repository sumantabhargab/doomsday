#!/usr/bin/env bash
# 5 | Tag an image
# Read line by line. Start in DevOps_Labs. Stop if a command fails.
cd Experiment5 || exit 1
ls -a
# Check the filenames. Write the seven instructions in Dockerfile.
# In this practice folder, nano opens the completed example.
cat requirements.txt
nano Dockerfile
# Save with Ctrl+O, Enter, Ctrl+X. Check the capital D and no extension.
cat Dockerfile

# Build once. Check the first image.
docker build -t webapp:v1 .
docker images

# Give the SAME image two more names. Source comes first.
docker tag webapp:v1 webapp:v2
docker tag webapp:v1 webapp:latest

# Show all three tags. Write the actual IDs from your terminal.
docker images
# All three IDs match. A changed release requires editing and rebuilding.
