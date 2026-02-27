SELECT c.Segment, SUM(o.Order_Total) as total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.Segment
ORDER BY total_revenue DESC;

SELECT c.First_Name, o.Order_ID, o.Order_Total,
    CASE WHEN Order_Total > 200 THEN 'High Value Order'
        ELSE 'Standard Order'
    END AS Order_Category
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.Order_Total DESC;