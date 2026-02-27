SELECT Region, SUM(Calculated_Revenue) as total_revenue
FROM Sales 
GROUP BY Region
ORDER BY total_revenue DESC;

WITH rep_revenue AS (
    SELECT
        Sales_Rep,
        SUM(Calculated_Revenue) AS total_revenue
    FROM Sales
    GROUP BY Sales_Rep
)
SELECT
    Sales_Rep,
    total_revenue,
    DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS performance_rank
FROM rep_revenue;


WITH product_popularity AS (
SELECT Product_Code,
SUM(Units_Sold) as total_units_sold
FROM Sales
GROUP BY Product_Code
)

SELECT 
  Product_Code,
  total_units_sold,
  DENSE_RANK() OVER (ORDER BY total_units_sold DESC) AS popularity_rank
FROM product_popularity;
  
  
