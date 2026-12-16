# Write your MySQL query statement below
WITH final_base AS (
    SELECT
        product_id,
        MIN(year) AS first_year,
        quantity,
        price
    FROM Sales
    GROUP BY product_id
)
SELECT 
    s.product_id,
    f.first_year,
    s.quantity,
    s.price
FROM final_base f JOIN Sales s ON f.product_id = s.product_id
WHERE s.year = f.first_year;