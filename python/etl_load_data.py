import pandas as pd
import sqlite3

# Load CSVs
users = pd.read_csv("../data/users.csv")
events = pd.read_csv("../data/events.csv")

# Connect to SQLite DB
conn = sqlite3.connect("conversion.db")

users.to_sql("users", conn, if_exists="replace", index=False)
events.to_sql("events", conn, if_exists="replace", index=False)

print("Data loaded successfully into conversion.db!")
