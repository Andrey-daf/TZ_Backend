-- Проверка иерархии категорий
SELECT c1.name as level1, c2.name as level2, c3.name as level3
FROM categories c1
LEFT JOIN categories c2 ON c2.parent_id = c1.id
LEFT JOIN categories c3 ON c3.parent_id = c2.id
WHERE c1.parent_id IS NULL;

-- Все товары с категориями
SELECT p.name, p.quantity, p.price, c.name as category
FROM products p
LEFT JOIN categories c ON p.category_id = c.id;

-- Заказы с клиентами
SELECT o.id, c.name as customer, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- Детализация заказов
SELECT o.id as order_id, c.name as customer, 
       p.name as product, oi.quantity, oi.price
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;