#!/usr/bin/env bash
# 1 | Branch, review and merge
# Read line by line. Start in DevOps_Labs. Stop if a command fails.
cd Experiment1 || exit 1
ls -a
# Set your identity for this repository only. Enter your own details.
git init -b main
read -rp "Your name: " author
read -rp "Your Git email: " email
git config user.name "$author"
git config user.email "$email"

# 1. Save the starting version on main.
echo "Student portal" > portal.txt
git add portal.txt
git commit -m "Start student portal"

# 2. Isolate the change on a short-lived feature branch.
git switch -c feature/registration
echo "Registration enabled" >> portal.txt
git add portal.txt
git commit -m "Enable registration"

# 3. Review what changed before merging. Press q to leave a pager.
git diff main...HEAD
git switch main
# --no-ff keeps a visible merge commit even when a fast-forward is possible.
git merge --no-ff feature/registration -m "Merge registration feature"

# 4. Check the result, then remove the merged local branch.
cat portal.txt
git branch -d feature/registration
git log --oneline --graph --all
git status
