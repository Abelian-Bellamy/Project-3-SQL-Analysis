from pathlib import Path
from getpass import getpass
import psycopg

# Locate the CSV file in the same folder as this script
csv_file = Path(__file__).parent / "Project_3_ecommerce_dataset.csv"

# Connect to PostgreSQL
conn = psycopg.connect(
    host="localhost",
    port=5432,
    dbname="postgres",
    user="postgres",
    password=getpass("Enter your PostgreSQL password: ")
)

# Import the CSV data
with conn.cursor() as cur:
    with open(csv_file, "r", encoding="utf-8") as file:
        with cur.copy("""
            COPY ecommerce_orders
            FROM STDIN
            WITH (FORMAT CSV, HEADER TRUE)
        """) as copy:
            while data := file.read(8192):
                copy.write(data)

conn.commit()
conn.close()

print("Data imported successfully!")