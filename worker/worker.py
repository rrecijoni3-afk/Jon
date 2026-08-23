import os
import sys
import time
import signal
import psycopg2

DB_HOST = os.getenv("DB_HOST", "postgres")
DB_NAME = os.getenv("DB_NAME", "appdb")
DB_USER = os.getenv("DB_USER", "dbuser")
DB_PASS = os.getenv("DB_PASSWORD", "supersecretpassword")
DB_PORT = os.getenv("DB_PORT", "5432")

running = True

def handle_signal(signum, frame):
    global running
    print("Worker pranoi sinjal mbylljeje. Po përfundon punët e fundit...", flush=True)
    running = False

signal.signal(signal.SIGTERM, handle_signal)
signal.signal(signal.SIGINT, handle_signal)

def connect_with_retry():
    while running:
        try:
            conn = psycopg2.connect(
                host=DB_HOST,
                database=DB_NAME,
                user=DB_USER,
                password=DB_PASS,
                port=DB_PORT,
                connect_timeout=3
            )
            print("Worker u lidh me sukses me PostgreSQL!", flush=True)
            return conn
        except Exception as e:
            print(f"DB nuk është gati ende ({e}). Po riprovohet pas 5 sekondave...", flush=True)
            time.sleep(5)
    return None

def main():
    print("Starting Worker Background Process...", flush=True)
    conn = connect_with_retry()

    job_counter = 0
    while running:
        job_counter += 1
        print(f"[{time.strftime('%Y-%m-%d %H:%M:%S')}] Processing Job #{job_counter}...", flush=True)
        
        if conn:
            try:
                with conn.cursor() as cur:
                    cur.execute("SELECT 1;")
            except Exception:
                print("Lidhja me DB u shkëput, po rimëkëmbet...", flush=True)
                conn = connect_with_retry()

        time.sleep(10)

    if conn:
        conn.close()
    print("Worker u mbyll pa probleme (Graceful Exit).", flush=True)

if __name__ == '__main__':
    main()

