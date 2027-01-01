import pandas as pd
from getpass import getpass
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

url = URL.create('mysql+pymysql', username='root',
                 password=getpass('MySQL password: '),
                 host='localhost', database='olist',
                 query={'charset': 'utf8mb4'})
engine = create_engine(url)

files = {
    'customers': 'olist_customers_dataset.csv',
    'orders': 'olist_orders_dataset.csv',
    'order_items': 'olist_order_items_dataset.csv',
    'reviews': 'olist_order_reviews_dataset.csv',
    'products': 'olist_products_dataset.csv',
    'categories': 'product_category_name_translation.csv'}

for table, f in files.items():
    df = pd.read_csv('data/' + f)
    for c in df.columns:
        if c.endswith(('_timestamp', '_date', '_at')):
            df[c] = pd.to_datetime(df[c])
    df.to_sql(table, engine, if_exists='replace', index=False, chunksize=5000)
    print(table, len(df))