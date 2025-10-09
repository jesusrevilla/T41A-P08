SELECT customers.name,orders.* from orders
join customers on orders.customer_id=customers.id;

SELECT order_items.order_id as order_id,products.name as product from order_items
join products on order_items.product_id=products.id;

SELECT customers.name, sum((order_items.quantity*products.price)) as subtotal from customers
join orders on orders.customer_id=customers.id
join order_items on order_items.order_id=orders.id
join products on order_items.product_id=products.id
group by customers.name;
