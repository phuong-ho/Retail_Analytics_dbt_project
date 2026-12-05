
import os
from pathlib import Path

import pandas as pd
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL


# 1. Configuration
DATA_DIR = Path("/usr/app/data/raw_csv")
SCHEMA = "raw"

TABLE_MAPPING = {
    "olist_customers_dataset.csv": "customers",
    "olist_orders_dataset.csv": "orders",
    "olist_order_items_dataset.csv": "order_items",
    "olist_products_dataset.csv": "products",
    "olist_sellers_dataset.csv": "sellers",
    "olist_order_payments_dataset.csv": "payments",
    "olist_order_reviews_dataset.csv": "reviews",
    "olist_geolocation_dataset.csv": "geolocation",
    "product_category_name_translation.csv": "category_translation",
}


# 2. Database connection
connection_url = URL.create(
    drivername="postgresql+psycopg2",
    username=os.environ["POSTGRES_USER"],
    password=os.environ["POSTGRES_PASSWORD"],
    host="postgres",
    port=5432,
    database=os.environ["POSTGRES_DB"],
)

engine = create_engine(connection_url)


# 3. Create raw schema
with engine.begin() as connection:
    connection.execute(
        text(f'CREATE SCHEMA IF NOT EXISTS "{SCHEMA}"')
    )


# 4. Reusable ingestion function
def load_csv_to_postgres(file_name, table_name):

    file_path = DATA_DIR / file_name

    if not file_path.exists():
        raise FileNotFoundError(file_path)

    print(f"Loading {file_name}...")

    df = pd.read_csv(
        file_path,
        dtype=str
    )

    df.columns = df.columns.str.strip().str.lower()

    row_count = len(df)

    df.to_sql(
        name=table_name,
        con=engine,
        schema=SCHEMA,
        if_exists="replace",
        index=False,
        chunksize=5000,
        method="multi"
    )

    print(
        f"Loaded {row_count:,} rows "
        f"into {SCHEMA}.{table_name}"
    )


# 5. Load all source tables
for file_name, table_name in TABLE_MAPPING.items():

    load_csv_to_postgres(
        file_name,
        table_name
    )


print("\nAll raw tables loaded successfully!")

engine.dispose()
