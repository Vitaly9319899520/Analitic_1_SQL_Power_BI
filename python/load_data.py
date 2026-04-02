import json
import psycopg2

conn = psycopg2.connect(
    host='192.168.3.160',
    port='5432',
    database='test',
    user='postgres',
    password='12345'
)

cursor = conn.cursor()

# читаем JSON
with open("../data/orders.json") as f:
    data = json.load(f)

# вставка данных
for row in data:
    cursor.execute("""
        INSERT INTO orders (order_id, customer_id, amount, order_date)
        VALUES (%s, %s, %s, %s)
    """, (
        row["order_id"],
        row["customer_id"],
        row["amount"],
        row["date"]
    ))

conn.commit()
cursor.close()
conn.close()

print("Данные загружены")