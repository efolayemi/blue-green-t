# app/app.py

from flask import Flask, jsonify
import os
import socket

app = Flask(__name__)

VERSION = os.getenv('APP_VERSION', '1.0.0')
ENVIRONMENT = os.getenv('ENVIRONMENT', 'unknown')

@app.route('/')
def home():
    return jsonify({
        'message': 'Hello from Blue-Green Deployment!',
        'version': VERSION,
        'environment': ENVIRONMENT,
        'hostname': socket.gethostname()
    })

@app.route('/health')
def health():
    return jsonify({
        'status': 'healthy',
        'version': VERSION
    }), 200

@app.route('/version')
def version():
    return jsonify({
        'version': VERSION,
        'environment': ENVIRONMENT
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=80)