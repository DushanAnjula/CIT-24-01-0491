import os
import time
import psycopg2
from flask import Flask

app = Flask(__name__)

# Fetch database connection details from environment variables
DB_HOST = os.environ.get("DB_HOST", "db-service")
DB_NAME = os.environ.get("DB_NAME", "mydb")
DB_USER = os.environ.get("DB_USER", "user")
DB_PASSWORD = os.environ.get("DB_PASSWORD", "password")

def get_db_connection():
    while True:
        try:
            conn = psycopg2.connect(
                host=DB_HOST, database=DB_NAME, user=DB_USER, password=DB_PASSWORD
            )
            return conn
        except psycopg2.OperationalError:
            print("Database not ready, retrying in 2 seconds...")
            time.sleep(2)

# Initialize database table
conn = get_db_connection()
cur = conn.cursor()
cur.execute("CREATE TABLE IF NOT EXISTS hits (count INT);")
cur.execute("SELECT count FROM hits;")
if cur.fetchone() is None:
    cur.execute("INSERT INTO hits (count) VALUES (0);")
conn.commit()
cur.close()
conn.close()

@app.route('/')
def hello():
    conn = get_db_connection()
    cur = conn.cursor()
    cur.execute("UPDATE hits SET count = count + 1;")
    cur.execute("SELECT count FROM hits;")
    count = cur.fetchone()[0]
    conn.commit()
    cur.close()
    conn.close()
    return f"<h1>Hello! This page has been viewed {count} times.</h1>"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
