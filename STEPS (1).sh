#!/usr/bin/env bash
# 2 | GitHub CLI and VS Code
# Read line by line. Start in DevOps_Labs. Stop if a command fails.
cd Experiment2 || exit 1
ls -a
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

# 1. Check the included workspace settings. In an empty lab directory,
# create them with mkdir -p .vscode and nano .vscode/settings.json.
cat .vscode/settings.json
echo "# CLI practice" > README.md
git add README.md .vscode/settings.json
git commit -m "Configure editor workspace"

# 2. Create a new private GitHub repo, connect origin and push.
gh repo create Experiment2 --private --source=. --remote=origin --push
git remote -v
gh repo view

# 3. On the desktop, open VS Code and install Remote - SSH.
# Choose Remote-SSH > Connect to Host, enter your lab user@host,
# then File > Open Folder and choose the path printed below.
pwd
# PuTTY alone cannot display the VS Code window. In the VS Code
# remote terminal, verify the CLI and set the editor for this repo.
# code --version
# git config core.editor "code --wait"
# git config --get core.editor
# Open Workspace Settings and verify Format On Save is enabled.
