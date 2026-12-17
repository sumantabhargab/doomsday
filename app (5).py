from flask import Flask

app = Flask(__name__)


@app.get("/")
def home():
    return "Hello from Flask v1"


if __name__ == "__main__":
    # Let requests from outside the container reach Flask.
    app.run(host="0.0.0.0", port=5000)
