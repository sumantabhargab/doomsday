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
