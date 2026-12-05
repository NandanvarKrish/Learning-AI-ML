from pathlib import Path

import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"

print("="*90)
print(f"Root directory: {ROOT}\n")

orders = pd.read_csv(DATA / "orders_raw.csv")
customers = pd.read_csv(DATA / "customers.csv")
products = pd.read_csv(DATA / "products.csv")

print(f"CHECK orders_shape: {orders.shape}")
print(f"CHECK customers_shape: {customers.shape}")
print(f"CHECK products_shape: {products.shape}")

print(f"CHECK dtype_counts: {dict(sorted(orders.dtypes.astype(str).value_counts().items()))}")

missing = orders.isna().sum()

print(f"CHECK missing_unit_price: {int(missing['unit_price'])}")
print(f"CHECK missing_region: {int(missing['region'])}")
print(f"CHECK missing_delivery_days: {int(missing['delivery_days'])}")
print(f"CHECK duplicate_rows: {int(orders.duplicated().sum())}")
print(f"CHECK channel_values: {sorted(orders['channel'].unique())}")
print(f"CHECK returned_values: {sorted(orders['returned'].unique())}")
print(f"CHECK date_range: {orders['order_date'].min()} to {orders['order_date'].max()}")
print(f"CHECK qty_min: {int(orders['qty'].min())}")
print(f"CHECK delivery_max: {float(orders['delivery_days'].max())}")
print(f"CHECK product_rows_duplicated: {int(products['product_id'].duplicated().sum())}")

print("="*90)