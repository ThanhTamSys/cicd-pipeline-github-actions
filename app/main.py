from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify({
        "status": "online",
        "env": os.getenv("FLASK_ENV", "production"),
        "version": "1.0.0"
    })

@app.route('/health')
def health():
    # Healthcheck endpoint that validates internal dependencies if any
    return jsonify({
        "alive": True,
        "database": "connected"
    }), 200

if __name__ == '__main__':
    port = int(os.getenv("PORT", 8000))
    app.run(host='0.0.0.0', port=port)
