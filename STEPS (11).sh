#!/usr/bin/env bash
# 6 | Flask and PostgreSQL
# Read line by line. Start in DevOps_Labs. Stop if a command fails.
cd Experiment6 || exit 1
ls -a
# Check the filenames. Write the seven instructions in Dockerfile.
# In this practice folder, nano opens the completed example.
cat requirements.txt
nano Dockerfile
# Save with Ctrl+O, Enter, Ctrl+X. Check the capital D and no extension.
cat Dockerfile

# Check that port 5000 is free. Stop only your own Experiment 4 container.
docker ps
cat docker-compose.yml
docker compose config --quiet
# The manual uses docker compose up -d. Add --build to rebuild after edits.
docker compose up -d --build
docker compose ps

# Expect web running and db healthy. Retry once Flask finishes starting.
curl http://localhost:5000/
# These paths and field names match the practice app. For the exam,
# check app.py and the HTML form for the actual routes and field names.
curl -L -d "name=Sumanta&department=CSE" http://localhost:5000/add
curl http://localhost:5000/students
# Show the saved row and logs.
docker compose logs
# After evaluation, stop the services. The named volume keeps your records.
# docker compose down
