from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def index():
    return jsonify(
        status="ok",
        message="Hello from Flask!",
        service="cloud-hw13",
    )


@app.get("/health")
def health():
    return jsonify(status="healthy")
