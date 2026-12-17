#!/usr/bin/env bash
# 3 | Lint and test Python and Node.js
# Read line by line. Start in DevOps_Labs. Stop if a command fails.
cd Experiment3 || exit 1
ls -a
# 1. The ZIP already places ci.yml in the correct hidden folder.
# If your teacher gives it loose, run these two commands first:
# mkdir -p .github/workflows
# mv ci.yml .github/workflows/
cat .github/workflows/ci.yml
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
git add app.py test_app.py app.js app.test.js eslint.config.mjs .github/workflows/ci.yml
git status
git commit -m "Initial commit"

# 3. Create an empty private repo and connect it as origin.
# If already created on GitHub, skip gh repo create.
gh repo create Experiment3 --private
owner=$(gh api user --jq .login)
git remote add origin "https://github.com/$owner/Experiment3.git"
git branch -M main
git push -u origin main

# 4. Allow a few seconds for GitHub to register the push.
gh run list --workflow ci.yml
# Select the latest run. If still pending, check again when finished.
gh run view
# Show both green jobs in GitHub > Actions > Lint and test.
