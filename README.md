DevOps lab • PuTTY cheat sheet
Jump to 4 Run · 5 Tag · 6 Compose · 7 Push · 1 Merge · 2 CLI · 3 CI · Fix errors · Source files
Dockerfile
Same seven lines for 4, 5, 6 and 7. First enter the assigned folder, e.g. cd Experiment4. Check ls -a, then type nano Dockerfile. Write only these lines inside nano.
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
EXPOSE 5000
CMD ["python", "app.py"]
Save Ctrl+O → Enter → Ctrl+X. Back in PuTTY, type cat Dockerfile to check.

Recall Get Python → choose folder → copy list → install list → copy app → declare port → start app.
Watch for	Remember
python:3.12-slim	Colon separates image and version.
/app vs app.py	Work in the folder. Run the file.
COPY requirements.txt .	The dot means the current folder inside the image. Match the actual filename in both COPY and RUN.
pip install	Spell out install. The flag is --no-cache-dir.
RUN vs CMD	Install at build time. Start Python when the container runs.
docker run -d -p	Lowercase. Background, then port mapping.
--name webapp-container webapp-image	Two dashes before name. No spaces within either name. Image goes last.
4 Run
Build → list → run → check → request. Start here after saving the Dockerfile in Experiment4.
docker build -t webapp-image .    # -t names the image. Final dot means build from here.
docker images                     # Show webapp-image

docker run -d -p 5000:5000 --name webapp-container webapp-image

docker ps                         # Show webapp-container with status Up
curl http://localhost:5000        # Show the webpage in PuTTY
Port rule HOST:CONTAINER. With -p 8080:5000, use curl localhost:8080. EXPOSE alone does not publish a port.

After showing the output, free port 5000 before Lab 6. Run these only for your own practice container.
docker stop webapp-container
docker rm webapp-container        # Optional, frees the name for another run
5 Tag
Build once → tag twice → compare IDs. Begin each new lab from the parent folder. Use cd .. if inside another experiment.
cd Experiment5
ls
nano Dockerfile                   # Write the same seven lines and save
docker build -t webapp:v1 .
docker images
docker tag webapp:v1 webapp:v2     # Existing name first, new name second
docker tag webapp:v1 webapp:latest
docker images
Show v1, v2 and latest have the same image ID. Tagging adds names. To package changed code, rebuild it.
6 Compose
Up → ps → curl → logs. The teacher supplies the Compose YAML.
cd Experiment6
ls
nano Dockerfile                   # Same seven lines
cat docker-compose.yml
docker compose up -d              # Add --build if you edited the app or Dockerfile
docker compose ps                 # Look for web and db
curl http://localhost:5000/       # Read the registration form
docker compose logs
Add and view a student in PuTTY with the practice app. Check the teacher's form action and field names if they differ.
curl -L -d "name=Sumanta&department=CSE" http://localhost:5000/add
curl http://localhost:5000/students
# After showing the saved row, stop your project
docker compose down
Viva Flask reaches PostgreSQL by service name db. A named volume preserves records after down. The practice YAML uses a health check to wait for PostgreSQL.
7 Push
Dockerfile → workflow → commit → push → edit → push again. Start from the parent folder. Use your own login on an individual lab account. If GitHub CLI shows another person's account, stop and ask the lab staff for your login.
cd Experiment7
ls -a
nano Dockerfile                   # Same seven lines
mkdir -p .github/workflows
# Move build.yml only if given in the project root
if [ -f build.yml ]; then mv build.yml .github/workflows/; fi
cat .github/workflows/build.yml   # Check the trigger includes main

gh auth status
# If signed out, run this next command without the leading #
# gh auth login --web --git-protocol https
gh auth setup-git

git init
git config user.name "Sumanta Bhargab"
git config user.email "YOUR_EMAIL"     # Replace with your Git email
git add app.py requirements.txt Dockerfile .github/workflows/build.yml
git status
git commit -m "Initial commit"
git branch -M main

# Create an empty repository. Skip this line if already created on GitHub.
gh repo create Experiment7 --private
git remote add origin https://github.com/USERNAME/Experiment7.git
# Replace USERNAME in the line above before typing it
git push -u origin main
gh run list                       # Wait a few seconds if empty
gh run view                       # Select the run and check the build

# Second push is part of the question
nano app.py                       # Change the greeting from v1 to v2 and save
git diff
git add app.py
git commit -m "Update greeting"
git push
gh run list --workflow build.yml --limit 2
git ls-files                      # Show the complete project structure
Show two successful runs under GitHub → Actions. The image builds on the GitHub runner. It won't appear in the lab server's docker images.
1 Merge
Main → branch → edit → commit → back to main → merge. Use a fresh folder. Replace YOUR_EMAIL before typing.
cd Experiment1 || exit 1
ls -a
# Set your identity for this repository only. Enter your own details.
git init -b main
git config user.name "Sumanta Bhargab"
git config user.email "YOUR_EMAIL"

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
2 CLI
Login → configure → push → verify. Use your own server account. For the VS Code part, open the remote folder through Remote - SSH on the desktop. The settings are in Source files.
cd Experiment2 || exit 1
ls -a
# Check the username. Continue only with your own account.
gh auth status
# If signed out, run the following command and follow the browser prompts.
# gh auth login --web --git-protocol https
gh auth setup-git
# Set your identity for this repository only. Enter your own details.
git init -b main
git config user.name "Sumanta Bhargab"
git config user.email "YOUR_EMAIL"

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
3 CI
Workflow → commit → push → two green jobs. This example uses the Python and Node files below. If given other files, stage the filenames your teacher provides. Lint checks code quality. Tests check results.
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
git config user.name "Sumanta Bhargab"
git config user.email "YOUR_EMAIL"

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
Fix errors
Problem	Quick check
Wrong folder or missing file	pwd, then ls -a. Linux filenames are case-sensitive.
Docker build needs an argument	Add the final space and dot in docker build -t webapp-image .
Name already in use	docker ps -a then reuse your stopped container with docker start webapp-container or choose a new name.
Port busy	Check docker ps. Use another host port or stop your own old container.
Connection refused	Wait for startup. Check docker logs webapp-container and Flask binding 0.0.0.0.
Compose fails	docker compose logs db and docker compose logs web
Remote already exists	git remote -v and verify the URL before pushing.
No workflow	git ls-files .github/workflows and git branch --show-current
Red cross	gh run view --log-failed
Forgot a flag	docker run --help, docker tag --help, git switch -h, gh repo create --help
Source files
Practice copies. Use the supplied app, dependencies and YAML in the exam. Labs 1–3 follow the syllabus and 4–7 follow the manual. Each heading below gives the relative filename inside that lab. Lab 1 creates its file with echo. The Dockerfile is at the top.
2 • Editor
.vscode/settings.json
{
  "editor.formatOnSave": true,
  "files.trimTrailingWhitespace": true,
  "files.insertFinalNewline": true,
  "git.enableSmartCommit": false
}
3 • Lint and test
app.py
def add(a, b):
    """Return the sum used by our test."""
    return a + b
test_app.py
import unittest

from app import add


class TestAdd(unittest.TestCase):
    def test_sum(self):
        self.assertEqual(add(2, 3), 5)
app.js
// Export the function so Node's test runner can import it.
module.exports = (a, b) => a + b;
app.test.js
const test = require('node:test');
const assert = require('node:assert/strict');
const add = require('./app.js');

test('addition', () => assert.equal(add(2, 3), 5));
eslint.config.mjs
// Flag unused variables and accidental assignments to constants.
export default [{ rules: { 'no-unused-vars': 'error', 'no-const-assign': 'error' } }];
.github/workflows/ci.yml
name: Lint and test
# Run both jobs when main changes or receives a pull request.
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]
permissions:
  contents: read
jobs:
  python:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: python -m pip install ruff
      - run: ruff check .
      - run: python -m unittest -v
  node:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: "22"
      - run: npx --yes eslint@9 app.js app.test.js
      - run: node --test
4, 5 and 7 • Shared Flask files
app.py
from flask import Flask

app = Flask(__name__)


@app.get("/")
def home():
    return "Hello from Flask v1"


if __name__ == "__main__":
    # Let requests from outside the container reach Flask.
    app.run(host="0.0.0.0", port=5000)
requirements.txt
Flask>=3.1,<4
6 • Student records
app.py
import os
from contextlib import closing

import psycopg2
from flask import Flask, redirect, render_template_string, request

app = Flask(__name__)
url = os.environ["DATABASE_URL"]


@app.get("/")
def form():
    return '''<form method="post" action="/add">
    <input name="name" placeholder="Name" required>
    <input name="department" placeholder="Department" required>
    <button>Add Student</button></form>
    <a href="/students">View Students</a>'''


@app.post("/add")
def add():
    # Pass values separately so PostgreSQL treats them as data.
    with closing(psycopg2.connect(url)) as db, db, db.cursor() as cur:
        cur.execute("INSERT INTO students (name, department) VALUES (%s, %s)",
                    (request.form["name"], request.form["department"]))
    return redirect("/students")


@app.get("/students")
def students():
    with closing(psycopg2.connect(url)) as db, db, db.cursor() as cur:
        cur.execute("SELECT name, department FROM students ORDER BY id")
        return render_template_string(
            "{% for n, d in rows %}<p>{{ n }} - {{ d }}</p>{% endfor %}",
            rows=cur.fetchall(),
        )


if __name__ == "__main__":
    # Compose waits for the database health check before starting Flask.
    with closing(psycopg2.connect(url)) as db, db, db.cursor() as cur:
        cur.execute("CREATE TABLE IF NOT EXISTS students "
                    "(id SERIAL PRIMARY KEY, name TEXT, department TEXT)")
    app.run(host="0.0.0.0", port=5000)
requirements.txt
Flask>=3.1,<4
psycopg2-binary>=2.9.10,<3
docker-compose.yml
services:
  db:
    image: postgres:16
    environment:
      POSTGRES_DB: college
      POSTGRES_USER: student
      # Throwaway local practice credentials only.
      POSTGRES_PASSWORD: lab_only
    volumes:
      - records:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U student -d college"]
      interval: 3s
      timeout: 3s
      retries: 20
  web:
    build: .
    ports:
      - "127.0.0.1:5000:5000"
    environment:
      # db is the Compose service name.
      DATABASE_URL: postgresql://student:lab_only@db:5432/college
    depends_on:
      db:
        condition: service_healthy
volumes:
  records: {}
7 • Build on push
.github/workflows/build.yml
name: Build on Push
# Only pushes to main trigger this exercise.
on:
  push:
    branches: [main]
permissions:
  contents: read
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      # Build on the GitHub runner. This does not publish an image.
      - name: Build Flask image
        run: docker build -t webapp:${{ github.sha }} .
      - name: Verify image
        run: docker images webapp
