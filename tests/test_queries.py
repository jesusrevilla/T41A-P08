import unittest
import psycopg2

class TestDatabase(unittest.TestCase):
    def setUp(self):
        # Conexión a la base de datos de prueba
        self.conn = psycopg2.connect(
            dbname="test_db",
            user="postgres",
            password="postgres",
            host="localhost"
        )
        self.cur = self.conn.cursor()

    # 🔍 --- CONSULTAS JOIN ---
    def test_customer_orders_join(self):
        """Verifica la relación entre customers y orders."""
        self.cur.execute("""
            EXPLAIN ANALYZE
            SELECT c.name, o.order_date
            FROM customers c
            JOIN orders o ON c.id = o.customer_id;
        """)
        plan = "\n".join(row[0] for row in self.cur.fetchall())
        # Se acepta cualquier tipo de JOIN eficiente
        self.assertTrue(
            any(keyword in plan for keyword in ["Nested Loop", "Hash Join", "Merge Join"]),
            f"No se encontró un plan de ejecución JOIN.\n{plan}"
        )

    def test_order_products_join(self):
        """Verifica la relación entre orders, order_items y products."""
        self.cur.execute("""
            EXPLAIN ANALYZE
            SELECT o.id, p.name, oi.quantity
            FROM orders o
            JOIN order_items oi ON o.id = oi.order_id
            JOIN products p ON oi.product_id = p.id;
        """)
        plan = "\n".join(row[0] for row in self.cur.fetchall())
        self.assertTrue(
            any(keyword in plan for keyword in ["Nested Loop", "Hash Join", "Merge Join"]),
            f"No se encontró un plan de ejecución JOIN.\n{plan}"
        )

    def test_total_spent_query(self):
        """Verifica que el total gastado por cliente devuelva resultados."""
        self.cur.execute("""
            SELECT c.name, SUM(p.price * oi.quantity)
            FROM customers c
            JOIN orders o ON c.id = o.customer_id
            JOIN order_items oi ON o.id = oi.order_id
            JOIN products p ON oi.product_id = p.id
            GROUP BY c.name
            ORDER BY total_spent DESC;
        """)
        results = self.cur.fetchall()
        # Debe haber al menos un cliente con total calculado
        self.assertTrue(len(results) >= 1)

    # ✅ --- REGLAS DE INTEGRIDAD ---
    def test_customers_constraints(self):
        """Prueba restricciones en customers: NOT NULL y UNIQUE."""
        # NOT NULL en name
        with self.assertRaises(psycopg2.errors.NotNullViolation):
            self.cur.execute("""
                INSERT INTO customers (email, city, signup_date)
                VALUES ('nulltest@example.com', 'TestCity', '2024-01-01');
            """)
            self.conn.commit()
        self.conn.rollback()

        # UNIQUE en email (usa un email ya existente del dataset)
        self.cur.execute("SELECT email FROM customers LIMIT 1;")
        existing_email = self.cur.fetchone()[0]
        with self.assertRaises(psycopg2.errors.UniqueViolation):
            self.cur.execute("""
                INSERT INTO customers (name, email, city, signup_date)
                VALUES ('DuplicateUser', %s, 'AnotherCity', '2024-01-02');
            """, (existing_email,))
            self.conn.commit()
        self.conn.rollback()

    def test_products_constraints(self):
        """Prueba restricciones en products: NOT NULL en name, tipo NUMERIC."""
        with self.assertRaises(psycopg2.errors.NotNullViolation):
            self.cur.execute("INSERT INTO products (price) VALUES (50.0);")
            self.conn.commit()
        self.conn.rollback()

        # Inserta y verifica NUMERIC(10,2)
        self.cur.execute("INSERT INTO products (name, price) VALUES ('TestProduct', 99.99);")
        self.conn.commit()
        self.cur.execute("SELECT price FROM products WHERE name = 'TestProduct';")
        price = self.cur.fetchone()[0]
        self.assertEqual(float(price), 99.99)

    def test_orders_constraints(self):
        """Prueba restricciones en orders: NOT NULL y FK a customers."""
        # order_date obligatorio
        with self.assertRaises(psycopg2.errors.NotNullViolation):
            self.cur.execute("INSERT INTO orders (customer_id) VALUES (1);")
            self.conn.commit()
        self.conn.rollback()

        # customer_id debe existir
        with self.assertRaises(psycopg2.errors.ForeignKeyViolation):
            self.cur.execute("INSERT INTO orders (customer_id, order_date) VALUES (999, '2025-01-01');")
            self.conn.commit()
        self.conn.rollback()

    def test_order_items_constraints(self):
        """Prueba restricciones en order_items: NOT NULL y FKs."""
        # quantity obligatorio
        with self.assertRaises(psycopg2.errors.NotNullViolation):
            self.cur.execute("INSERT INTO order_items (order_id, product_id) VALUES (1, 1);")
            self.conn.commit()
        self.conn.rollback()

        # order_id debe existir
        with self.assertRaises(psycopg2.errors.ForeignKeyViolation):
            self.cur.execute("INSERT INTO order_items (order_id, product_id, quantity) VALUES (999, 1, 2);")
            self.conn.commit()
        self.conn.rollback()

        # product_id debe existir
        with self.assertRaises(psycopg2.errors.ForeignKeyViolation):
            self.cur.execute("INSERT INTO order_items (order_id, product_id, quantity) VALUES (1, 999, 2);")
            self.conn.commit()
        self.conn.rollback()

    def tearDown(self):
        self.cur.close()
        self.conn.close()

if __name__ == "__main__":
    unittest.main()
