import csv
import random
import uuid
from datetime import datetime, timedelta

def generate_mock_sales_data(filename, num_records=50000):
    categories = ['Electronics', 'Clothing', 'Home & Kitchen', 'Sports', 'Books']
    products = {
        'Electronics': [('Laptop', 1200.00), ('Smartphone', 800.00), ('Headphones', 150.00), ('Monitor', 300.00)],
        'Clothing': [('T-Shirt', 20.00), ('Jeans', 50.00), ('Jacket', 100.00), ('Sneakers', 80.00)],
        'Home & Kitchen': [('Coffee Maker', 60.00), ('Blender', 40.00), ('Vacuum Cleaner', 200.00)],
        'Sports': [('Yoga Mat', 25.00), ('Dumbbells', 45.00), ('Tennis Racket', 120.00)],
        'Books': [('Fiction Novel', 15.00), ('Business Guide', 25.00), ('Cookbook', 30.00)]
    }

    statuses = ['Completed', 'Completed', 'Completed', 'Completed', 'Completed', 'Returned', 'Canceled']
    
    start_date = datetime(2023, 1, 1)
    end_date = datetime(2023, 12, 31)
    date_diff = end_date - start_date

    records = []
    
    print(f"Generating {num_records} records...")
    
    for _ in range(num_records):
        transaction_id = str(uuid.uuid4())
        customer_id = random.randint(1000, 5000)
        
        category = random.choice(categories)
        product_name, base_price = random.choice(products[category])
        
        # Add some price variation
        price = round(base_price * random.uniform(0.9, 1.1), 2)
        quantity = random.randint(1, 5)
        revenue = price * quantity
        
        # Random date within the year
        random_days = random.randint(0, date_diff.days)
        transaction_date = start_date + timedelta(days=random_days)
        
        status = random.choice(statuses)
        
        records.append([
            transaction_id, customer_id, product_name, category, 
            transaction_date.strftime('%Y-%m-%d'), quantity, price, revenue, status
        ])

    # Inject Anomalies (Duplicates and Missing Values) to simulate the problem fixed in the README
    print("Injecting anomalies (duplicates & missing values)...")
    
    # 1. Add duplicates
    num_duplicates = int(num_records * 0.02) # 2% duplicates
    duplicates = random.sample(records, num_duplicates)
    records.extend(duplicates)
    
    # 2. Add missing revenue values
    num_missing = int(num_records * 0.01) # 1% missing revenue
    for i in random.sample(range(len(records)), num_missing):
        records[i][7] = '' # Clear revenue

    # Shuffle to mix duplicates naturally
    random.shuffle(records)

    print(f"Writing to {filename}...")
    with open(filename, mode='w', newline='', encoding='utf-8') as file:
        writer = csv.writer(file)
        writer.writerow(['transaction_id', 'customer_id', 'product_name', 'category', 'transaction_date', 'quantity', 'price', 'revenue', 'status'])
        writer.writerows(records)

    print(f"Successfully generated {len(records)} records (including anomalies) in {filename}")

if __name__ == '__main__':
    generate_mock_sales_data('../data/sales_transactions.csv', 50000)
