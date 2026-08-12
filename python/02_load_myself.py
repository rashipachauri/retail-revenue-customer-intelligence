import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL
df = pd.read_csv("data/processed/superstore_clean.csv")

connection_url = URL.create(
    "mysql+pymysql",
    username="root",
    password="Rashi@123",
    host="localhost",
    port=3306,
    database="retail_intelligence"
)

engine = create_engine(connection_url)
# Convert CSV column names to match MySQL table
df.columns = [
    "row_id",
    "order_id",
    "order_date",
    "ship_date",
    "ship_mode",
    "customer_id",
    "customer_name",
    "segment",
    "country",
    "city",
    "state",
    "postal_code",
    "region",
    "product_id",
    "category",
    "sub_category",
    "product_name",
    "sales",
    "shipping_days",
    "order_year",
    "order_month",
    "order_month_name",
    "order_quarter",
    "order_weekday"
]
# Load data into MySQL
df.to_sql(
    "superstore",
    con=engine,
    if_exists="append",
    index=False
)

print("Data successfully loaded into MySQL!")
print("Rows loaded:", len(df))