-- Business question: How many complaints did each product receive per year?
SELECT 
    Product,
    EXTRACT(year FROM "Date received") AS year,
    COUNT(*) AS complaints
FROM complaints
GROUP BY Product, year
ORDER BY year, complaints DESC;