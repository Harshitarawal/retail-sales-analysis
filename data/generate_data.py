import pandas as pd
import numpy as np
import random
from datetime import datetime, timedelta

np.random.seed(42)
random.seed(42)

n = 5000
categories = ['Electronics', 'Clothing', 'Home & Garden', 'Sports', 'Food & Beverages', 'Books', 'Toys']
regions = ['North', 'South', 'East', 'West', 'Central']
payment_methods = ['Credit Card', 'Debit Card', 'UPI', 'Cash', 'Net Banking']
channels = ['Online', 'In-Store', 'Mobile App']
cities = ['Mumbai', 'Delhi', 'Bangalore', 'Chennai', 'Hyderabad', 'Pune', 'Kolkata', 'Ahmedabad', 'Jaipur', 'Surat']

products = {
    'Electronics': [('Laptop', 45000, 80000), ('Smartphone', 15000, 60000), ('Headphones', 1500, 8000), ('Tablet', 20000, 45000)],
    'Clothing':    [('T-Shirt', 300, 1200), ('Jeans', 800, 3000), ('Dress', 600, 4000), ('Jacket', 1500, 8000)],
    'Home & Garden':[('Table Lamp', 500, 3000), ('Bedsheet Set', 400, 2000), ('Cookware', 800, 5000), ('Plant Pot', 200, 1500)],
    'Sports':      [('Running Shoes', 2000, 8000), ('Yoga Mat', 400, 2000), ('Dumbbells', 800, 5000), ('Cricket Bat', 500, 3000)],
    'Food & Beverages':[('Coffee Beans', 300, 1500), ('Protein Powder', 1200, 4000), ('Tea Pack', 150, 800), ('Olive Oil', 400, 2000)],
    'Books':       [('Fiction Novel', 200, 800), ('Self-Help Book', 250, 700), ('Textbook', 400, 2500), ('Comic Book', 100, 500)],
    'Toys':        [('Board Game', 500, 3000), ('Action Figure', 300, 1500), ('LEGO Set', 1000, 6000), ('Puzzle', 300, 1200)],
}

first_names = ['Aanya','Rohan','Priya','Vikram','Sneha','Arjun','Divya','Karan','Meera','Rahul',
               'Pooja','Amit','Neha','Sanjay','Anjali','Suresh','Kavya','Raj','Simran','Deepak']
last_names = ['Sharma','Patel','Reddy','Kumar','Singh','Gupta','Joshi','Nair','Mehta','Verma']

def random_date(start, end):
    delta = end - start
    random_days = random.randint(0, delta.days)
    return start + timedelta(days=random_days)

start_date = datetime(2023, 1, 1)
end_date = datetime(2024, 12, 31)

rows = []
for i in range(n):
    cat = random.choice(categories)
    prod_name, price_min, price_max = random.choice(products[cat])
    unit_price = round(random.uniform(price_min, price_max), 2)
    qty = random.randint(1, 5)
    discount_pct = random.choice([0, 0, 0, 5, 10, 15, 20])
    discount_amt = round(unit_price * qty * discount_pct / 100, 2)
    total_revenue = round(unit_price * qty - discount_amt, 2)
    order_date = random_date(start_date, end_date)
    name = f"{random.choice(first_names)} {random.choice(last_names)}"
    rows.append({
        'order_id': f'ORD{10000+i}',
        'customer_id': f'CUST{random.randint(1000,3000)}',
        'customer_name': name,
        'region': random.choice(regions),
        'city': random.choice(cities),
        'category': cat,
        'product_name': prod_name,
        'channel': random.choice(channels),
        'payment_method': random.choice(payment_methods),
        'order_date': order_date.strftime('%Y-%m-%d'),
        'quantity': qty,
        'unit_price': unit_price,
        'discount_pct': discount_pct,
        'discount_amount': discount_amt,
        'total_revenue': total_revenue,
        'is_returned': random.choices([0, 1], weights=[92, 8])[0],
    })

df = pd.DataFrame(rows)
df.to_csv('/home/claude/portfolio/retail-sales-analysis/data/retail_sales.csv', index=False)
print(f"Generated {len(df)} rows.")
print(df.head(3).to_string())
