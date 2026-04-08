
SELECT
    p.name                    AS product,
    SUM(oi.quantity)          AS total_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC;



SELECT
    c.name                              AS customer,
    SUM(p.price * oi.quantity)          AS total_spent
FROM Customers c
JOIN Orders     o  ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id   = oi.order_id
JOIN Products   p  ON oi.product_id = p.product_id
GROUP BY c.name
ORDER BY total_spent DESC;


SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')  AS month,
    SUM(p.price * oi.quantity)          AS revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id   = oi.order_id
JOIN Products   p  ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;



SELECT
    p.category                          AS category,
    SUM(p.price * oi.quantity)          AS total_sales
FROM Products    p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_sales DESC;



SELECT c.name AS inactive_customer
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;



SELECT
    c.name                              AS customer,
    SUM(p.price * oi.quantity)          AS total_spent
FROM Customers  c
JOIN Orders      o  ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id    = oi.order_id
JOIN Products    p  ON oi.product_id = p.product_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 2;
