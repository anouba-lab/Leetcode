# Write your MySQL query statement below
WITH tab_a AS (
    SELECT
        customer_number,
        COUNT(order_number) AS total_orders
    FROM Orders
    GROUP BY customer_number
)
SELECT
    customer_number
FROM tab_a
WHERE total_orders = (SELECT MAX(total_orders) FROM tab_a);