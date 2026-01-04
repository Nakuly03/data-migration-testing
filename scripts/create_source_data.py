import pandas as pd
import random
from datetime import datetime, timedelta

rows = []
countries = ['India', 'USA', 'UK']

for i in range(1, 501):
    dob = datetime(1985, 1, 1) + timedelta(days=random.randint(0, 12000))
    rows.append([
        i,
        f'First{i}',
        f'Last{i}',
        dob.date(),
        random.choice(countries),
        round(random.uniform(1000, 50000), 2),
        datetime(2020, 1, 1).date()
    ])

df = pd.DataFrame(rows, columns=[
    'customer_id',
    'first_name',
    'last_name',
    'dob',
    'country',
    'balance',
    'created_date'
])

df.to_csv('source_customer.csv', index=False)
print("source_customer.csv created successfully")
