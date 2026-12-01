WITH Highest_Order AS (
    SELECT customer_number,
           COUNT(*) AS total_orders
    FROM Orders
    GROUP BY customer_number
)
SELECT customer_number
FROM Highest_Order
ORDER BY total_orders DESC
LIMIT 1;