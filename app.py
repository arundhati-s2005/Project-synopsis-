from flask import Flask, jsonify, request

app = Flask(__name__)


# Basic home route
@app.route("/")
def home():
    return "<h1>Hello, Flask!</h1>"


# Dynamic URL parameter route
@app.route("/user/<name>")
def greet_user(name):
    return f"Hello, {name}!"


# Simple JSON API endpoint (GET and POST)
@app.route("/api/echo", methods=["GET", "POST"])
def echo():
    if request.method == "POST":
        data = request.get_json() or {}
        return jsonify({"received": data}), 201
    return jsonify({"message": "Send a POST request with JSON data"})


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000, debug=False)
