import unittest
import psycopg2

class TestDatabase(unittest.TestCase):
    def setUp(self):
        self.conn = psycopg2.connect(
            dbname="test_db",
            user="postgres",
            password="postgres",
            host="localhost"
        )
        self.cur = self.conn.cursor()

    # 🔍 JOIN queries
    def test_customer_orders_join(self):
        self.cur.execute("SET enable_hashjoin = OFF;")
        self.cur.execute("SET enable_mergejoin = OFF;")
        self.cur.execute("""
            EXPLAIN ANALYZE
            SELECT c.name, o.order_date
            FROM customers c
            JOIN orders o ON c.id_customers = o.customer_id;
        """)
        plan = "\n".join(row[0] for row in self.cur.fetchall())
        self.assertIn("Nested Loop", plan)

    def test_order_products_join(self):
        self.cur.execute("SET enable_hashjoin = OFF;")
        self.cur.execute("SET enable_mergejoin = OFF;")
        self.cur.execute("""
            EXPLAIN ANALYZE
            SELECT o.id_orders, p.name, oi.quantity
            FROM orders o
            JOIN order_items oi ON o.id_orders = oi.order_id
            JOIN products p ON oi.product_id = p.id_products;
        """)
        plan = "\n".join(row[0] for row in self.cur.fetchall())
        self.assertIn("Nested Loop", plan)

    def test_total_spent_query(self):
        self.cur.execute("""
            SELECT c.name, SUM(p.price * oi.quantity)
            FROM customers c
            JOIN orders o ON c.id_customers = o.customer_id
            JOIN order_items oi ON o.id_orders = oi.order_id
            JOIN products p ON oi.product_id = p.id_products
            GROUP BY c.name;
        """)
        results = self.cur.fetchall()
        self.assertTrue(len(results) > 0)
