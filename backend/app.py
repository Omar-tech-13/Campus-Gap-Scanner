import os
import json
from flask import Flask, jsonify, render_template
from flask_cors import CORS

# 1. Initialize Flask App
app = Flask(__name__)

# 2. Enable CORS (Allows your frontend to talk to this backend)
CORS(app)

# 3. Define Paths (Ensures Python finds your data folder)
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
# Going up one level from 'backend' to reach the 'data' folder
MOCK_JOBS_FILE = os.path.join(BASE_DIR, '..', 'data', 'mock_jobs.json')

@app.route('/', methods=['GET'])
def home():
    """
    The Home Page of your API.
    """
    return jsonify({
        "project": "Campus-to-Career Gap Scanner",
        "author": "Omar Rashid Lone",
        "university": "Cluster University Srinagar",
        "status": "API is Online",
        "endpoints": {
            "dashboard": "/dashboard",
            "jobs_data": "/api/jobs"
        }
    }), 200

@app.route('/dashboard')
def dashboard():
    """
    Serves the visual dashboard from the templates folder.
    """
    return render_template('dashboard.html')

@app.route('/api/jobs', methods=['GET'])
def get_jobs():
    """
    Reads mock_jobs.json and sends it to the browser/dashboard.
    """
    try:
        if not os.path.exists(MOCK_JOBS_FILE):
            return jsonify({"error": f"File not found at {MOCK_JOBS_FILE}"}), 404

        with open(MOCK_JOBS_FILE, 'r') as f:
            jobs_data = json.load(f)
        
        return jsonify(jobs_data), 200

    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    print("🚀 Campus-Gap-Scanner Backend is LIVE!")
    print(f"📂 Serving data from: {MOCK_JOBS_FILE}")
    print("🖥️  Dashboard available at: http://127.0.0.1:5000/dashboard")
    app.run(debug=True, port=5000)