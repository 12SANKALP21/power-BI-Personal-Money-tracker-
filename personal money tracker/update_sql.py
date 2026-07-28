import pandas as pd
from sqlalchemy import create_engine, text

# -----------------------------
# PostgreSQL Connection
# -----------------------------
engine = create_engine(
    "postgresql+psycopg2://postgres:12Sankalp21@localhost:5432/money_tracker"
)

# -----------------------------
# Read CSV Files
# -----------------------------
college = pd.read_csv(r"D:\SANKALP\PERSPONAL\BUDGET\College_Expense.csv")
master = pd.read_csv(r"D:\SANKALP\PERSPONAL\BUDGET\Mastersheet.csv")

# -----------------------------
# Clean Column Names
# -----------------------------
college.columns = (
    college.columns
    .str.strip()
    .str.lower()
    .str.replace(" ", "_", regex=False)
    .str.replace(".", "_", regex=False)
)

master.columns = (
    master.columns
    .str.strip()
    .str.lower()
    .str.replace(" ", "_", regex=False)
    .str.replace(".", "_", regex=False)
)

# -----------------------------
# Rename Reserved Keywords
# -----------------------------
master.rename(
    columns={
        "from": "out_from",
        "to": "get_to"
    },
    inplace=True
)

# -----------------------------
# Dates
# -----------------------------
college["dates"] = pd.to_datetime(college["dates"]).dt.date
master["dates"] = pd.to_datetime(master["dates"]).dt.date

# -----------------------------
# Delete Old Data
# -----------------------------
with engine.begin() as conn:
    conn.execute(text("DELETE FROM college_expense;"))
    conn.execute(text("DELETE FROM mastersheet;"))

# -----------------------------
# Insert Fresh Data
# -----------------------------
college.to_sql(
    "college_expense",
    engine,
    if_exists="append",
    index=False
)

master.to_sql(
    "mastersheet",
    engine,
    if_exists="append",
    index=False
)

print("✅ PostgreSQL Updated Successfully!")