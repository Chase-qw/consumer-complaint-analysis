-- Business question: What is the year-over-year change in complaints for each product?

WITH complaints_per_year AS (
    SELECT 
        Product,
        EXTRACT(YEAR FROM "Date received") AS year,
        COUNT(*) AS complaints,

    FROM complaints
    WHERE EXTRACT(YEAR FROM "Date received") BETWEEN 2000 AND 2025
    GROUP BY Product, year
)
select
    Product,
    year,
    complaints,
    lag(complaints) OVER (PARTITION BY Product ORDER BY year) AS previous_year_complaints,
    CASE 
        WHEN lag(complaints) OVER (PARTITION BY Product ORDER BY year) IS NULL THEN NULL
        ELSE (complaints - lag(complaints) OVER (PARTITION BY Product ORDER BY year)) * 100.0 / lag(complaints) OVER (PARTITION BY Product ORDER BY year)
    END AS yoy_change_percentage
from complaints_per_year
order by Product, year;