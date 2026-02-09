import logging
import os
import pandas as pd
import psycopg2
from dotenv import load_dotenv

# Load environment variables from .env file
load_dotenv()

# Logging setup
logging.basicConfig(
    filename="scheduler_log.txt",
    level=logging.INFO,
    format="%(asctime)s - %(message)s"
)

logging.info("Script started")

# Connect to PostgreSQL using environment variables
conn = psycopg2.connect(
    host=os.getenv("DB_HOST"),
    port=os.getenv("DB_PORT"),
    database=os.getenv("DB_NAME"),
    user=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD")
)

# Read automated cohort view
query = "SELECT * FROM cohort_retention_view;"
df = pd.read_sql(query, conn)

# Convert datetime to date (Excel-safe)
df["cohort_month"] = df["cohort_month"].dt.date

# Export to Excel
output_path = r"C:\Users\mvars\Desktop\Customer-Retention\daily_cohort_report.xlsx"
df.to_excel(output_path, index=False)

conn.close()

print("Daily cohort report generated successfully.")
logging.info("Script completed successfully")
