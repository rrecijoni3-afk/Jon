import os
import sys
import signal
import psycopg2
from flask import Flask, jsonify

app = Flask(__name__)

DB_HOST = os.getenv("DB_HOST", "postgres")
DB_NAME = os.getenv("DB_NAME", "appdb")
DB_USER = os.getenv("DB_USER", "dbuser")
DB_PASS = os.getenv("DB_PASSWORD", "supersecretpassword")
DB_PORT = os.getenv("DB_PORT", "5432")

def get_db_connection():
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASS,
            port=DB_PORT,
            connect_timeout=3
        )
        return conn
    except Exception as e:
        app.logger.error(f"Gabim gjatë lidhjes me DB: {e}")
        return None

def graceful_shutdown(signum, frame):
    app.logger.info("Marrja e sinjalit të mbylljes (SIGTERM/SIGINT). Po mbyllim API...")
    sys.exit(0)

signal.signal(signal.SIGTERM, graceful_shutdown)
signal.signal(signal.SIGINT, graceful_shutdown)

@app.route('/healthz', methods=['GET'])
def liveness():
    return jsonify({"status": "alive"}), 200

@app.route('/readyz', methods=['GET'])
def readiness():
    conn = get_db_connection()
    if conn:
        conn.close()
        return jsonify({"status": "ready", "database": "connected"}), 200
    return jsonify({"status": "not_ready", "database": "disconnected"}), 503

@app.route('/api/v1/data', methods=['GET'])
def get_data():
    version = os.getenv("APP_VERSION", "1.0.0")
    conn = get_db_connection()
    db_status = "connected" if conn else "disconnected"
    if conn:
        conn.close()

    return jsonify({
        "status": "success",
        "service": "api",
        "version": version,
        "database_status": db_status
    }), 200

if __name__ == '__main__':
    port = int(os.getenv("PORT", 5000))
    app.run(host='0.0.0.0', port=port)
