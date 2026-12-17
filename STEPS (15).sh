#!/usr/bin/env bash
# 7 | Build on push
# Read line by line. Start in DevOps_Labs. Stop if a command fails.
cd Experiment7 || exit 1
ls -a
# Check the filenames. Write the seven instructions in Dockerfile.
# In this practice folder, nano opens the completed example.
cat requirements.txt
nano Dockerfile
# Save with Ctrl+O, Enter, Ctrl+X. Check the capital D and no extension.
cat Dockerfile
# 1. The ZIP already places build.yml in the correct hidden folder.
# If your teacher gives it loose, run these two commands first:
# mkdir -p .github/workflows
# mv build.yml .github/workflows/
cat .github/workflows/build.yml
# Check the username. Continue only with your own account.
gh auth status
# If signed out, run the following command and follow the browser prompts.
# gh auth login --web --git-protocol https
gh auth setup-git
# Set your identity for this repository only. Enter your own details.
git init -b main
read -rp "Your name: " author
read -rp "Your Git email: " email
git config user.name "$author"
git config user.email "$email"

# 2. Stage the project including the workflow. Inspect before committing.
git add Dockerfile app.py requirements.txt .github/workflows/build.yml
git status
git commit -m "Initial commit"

# 3. Create an empty private repo and connect it as origin.
# If already created on GitHub, skip gh repo create.
gh repo create Experiment7 --private
owner=$(gh api user --jq .login)
git remote add origin "https://github.com/$owner/Experiment7.git"
git branch -M main
git push -u origin main

# 4. Allow a few seconds for GitHub to register the push.
gh run list --workflow build.yml
# Select the latest run. If still pending, check again when finished.
gh run view

# 5. After the first success, change the greeting from v1 to v2 and save.
nano app.py
git diff
# Confirm a change appears before committing.
git add app.py
git commit -m "Update greeting to v2"
git push

# 6. Show the two different commits and their successful workflow runs.
git log -2 --oneline
gh run list --workflow build.yml --limit 2
# Select the new run and inspect the Build Flask image step.
gh run view --log
# Record your project structure, including the hidden workflow directory.
git ls-files
