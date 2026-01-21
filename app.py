from flask import Flask, jsonify
# Reliability Best Practice: A Health Check Endpoint
# Load balancers use this to check if the app is alive.
app = Flask(__name__)

@app.route('/health', methods=['GET'])
def health_check():
    return jsonify({
        "status": "healthy",
        "version": "2.0.0",
        "message": "Deployed via CI/CD Pipeline!"
    }), 200

@app.route('/', methods=['GET'])
def home():
    return jsonify({"message": "Welcome to the DevOps Sentiment API!"}), 200

if __name__ == '__main__':
    # host='0.0.0.0' is CRITICAL for Docker.
    # It tells Flask to listen on all network interfaces, not just localhost.
    app.run(host='0.0.0.0', port=5001)