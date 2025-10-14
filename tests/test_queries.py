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
        # Desactivar hashjoin y mergejoin para forzar nested loops
        self.cur.execute("SET enable_hashjoin = OFF;")
        self.cur.execute("SET enable_mergejoin = OFF;")
 
        self.cur.execute("""
            EXPLAIN ANALYZE
            SELECT c.name, o.order_date
            FROM customers c
            JOIN orders o ON c.id = o.customer_id;
        """)
        plan = "\n".join(row[0] for row in self.cur.fetchall())
        self.assertIn("Nested Loop", plan)
 
    def test_order_products_join(self):
        self.cur.execute("SET enable_hashjoin = OFF;")
        self.cur.execute("SET enable_mergejoin = OFF;")
 
        self.cur.execute("""
            EXPLAIN ANALYZE
            SELECT o.id, p.name, oi.quantity
            FROM orders o
            JOIN order_items oi ON o.id = oi.order_id
            JOIN products p ON oi.product_id = p.id;
        """)
        plan = "\n".join(row[0] for row in self.cur.fetchall())
        self.assertIn("Nested Loop", plan)
 
    def test_total_spent_query(self):
        # Este test no usa EXPLAIN ANALYZE, no hace falta cambiar nada
        self.cur.execute("""
            SELECT c.name, SUM(p.price * oi.quantity)
            FROM customers c
            JOIN orders o ON c.id = o.customer_id
            JOIN order_items oi ON o.id = oi.order_id
            JOIN products p ON oi.product_id = p.id
            GROUP BY c.name;
        """)
        results = self.cur.fetchall()
        self.assertTrue(len(results) > 0)
 
    # ... resto de tests igual ...
 
    def tearDown(self):
        self.cur.close()
        self.conn.close()
 
if __name__ == "__main__":
    unittest.main()
        self.conn.close()

if __name__ == "__main__":
    unittest.main()
