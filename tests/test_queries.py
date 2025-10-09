import unittest
import psycopg2


class TestDatabase(unittest.TestCase):
    """Pruebas automáticas para validar estructura, integridad y consultas SQL."""

    def setUp(self):
        # Conexión a la base de datos de pruebas
        self.conn = psycopg2.connect(
            dbname="test_db",
            user="postgres",
            password="postgres",
            host="localhost"
        )
        self.cur = self.conn.cursor()

    # 🔍 JOIN queries ----------------------------------------------------------

    def test_customer_orders_join(self):
        """Verifica que exista un plan de ejecución con JOIN entre customers y orders."""
        self.cur.execute("""
            EXPLAIN ANALYZE
            SELECT c.name, o.order_date
            FROM customers c
            JOIN orders o ON c.id = o.customer_id;
        """)
        plan = "\n".join(row[0] for row in self.cur.fetchall())
        self.assertTrue(
            any(keyword in plan for keyword in ["Nested Loop", "Hash Join", "Merge Join"]),
            f"Expected a JOIN operation in plan, got:\n{plan}"
        )

    def test_order_products_join(self):
        """Verifica JOIN entre orders, order_items y products."""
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
            f"Expected a JOIN operation in plan, got:\n{plan}"
        )

    def test_total_spent_query(self):
        """Verifica que la consulta del total gastado por cliente funcione y devuelva filas."""
        self.cur.execute("""
            SELECT c.name, SUM(p.price * oi.quantity) AS total_spent
            FROM customers c
            JOIN orders o ON c.id = o.customer_id
            JOIN order_items oi ON o.id = oi.order_id
            JOIN products p ON oi.product_id = p.id
            GROUP BY c.name
            ORDER BY total_spent DESC;
        """)
        results = self.cur.fetchall()
        self.assertTrue(len(results) > 0, "La consulta no devolvió resultados.")

    # ⚙️ Constraints -----------------------------------------------------------

    def test_customers_constraints(self):
        """Prueba las restricciones NOT NULL y UNIQUE en customers."""
        # NOT NULL en name
        with self.assertRaises(psycopg2.errors.NotNullViolation):
            self.cur.execute("""
                INSERT INTO customers (email, city, signup_date)
                VALUES ('test@example.com', 'TestCity', '2023-01-01');
            """)
            self.conn.commit()
        self.conn.rollback()

        # UNIQUE en email
        self.cur.execute("SELECT email FROM customers LIMIT 1;")
        existing_email = self.cur.fetchone()[0]
        with self.assertRaises(psycopg2.errors.UniqueViolation):
            self.cur.execute(f"""
                INSERT INTO customers (name, email, city, signup_date)
                VALUES ('Duplicate', '{existing_email}', 'City', '2023-05-01');
            """)
            self.conn.commit()
        self.conn.rollback()

    def test_products_constraints(self):
        """Prueba las restricciones en products."""
        # NOT NULL en name
        with self.assertRaises(psycopg2.errors.NotNullViolation):
            self.cur.execute("INSERT INTO products (price) VALUES (100.0);")
            self.conn.commit()
        self.conn.rollback()

        # Inserción válida con NUMERIC
        self.cur.execute("INSERT INTO products (name, price) VALUES ('TestProduct', 99.99);")
        self.conn.commit()
        self.cur.execute("SELECT price FROM products WHERE name = 'TestProduct';")
        price = self.cur.fetchone()[0]
        self.assertEqual(float(price), 99.99)

    def test_orders_constraints(self):
        """Prueba restricciones en orders."""
        # NOT NULL en order_date
        with self.assertRaises(psycopg2.errors.NotNullViolation):
            self.cur.execute("INSERT INTO orders (customer_id) VALUES (1);")
            self.conn.commit()
        self.conn.rollback()

        # FOREIGN KEY customer_id
        with self.assertRaises(psycopg2.errors.ForeignKeyViolation):
            self.cur.execute("INSERT INTO orders (customer_id, order_date) VALUES (999, '2023-01-01');")
            self.conn.commit()
        self.conn.rollback()

    def test_order_items_constraints(self):
        """Prueba restricciones en order_items."""
        # NOT NULL en quantity
        with self.assertRaises(psycopg2.errors.NotNullViolation):
            self.cur.execute("INSERT INTO order_items (order_id, product_id) VALUES (1, 1);")
            self.conn.commit()
        self.conn.rollback()

        # FOREIGN KEY en order_id
        with self.assertRaises(psycopg2.errors.ForeignKeyViolation):
            self.cur.execute("INSERT INTO order_items (order_id, product_id, quantity) VALUES (999, 1, 1);")
            self.conn.commit()
        self.conn.rollback()

        # FOREIGN KEY en product_id
        with self.assertRaises(psycopg2.errors.ForeignKeyViolation):
            self.cur.execute("INSERT INTO order_items (order_id, product_id, quantity) VALUES (1, 999, 1);")
            self.conn.commit()
        self.conn.rollback()

    # --------------------------------------------------------------------------

    def tearDown(self):
        self.cur.close()
        self.conn.close()


if __name__ == "__main__":
    unittest.main()

