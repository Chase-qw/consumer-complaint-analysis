-- Business question: How many complaints did each product receive per year?

SELECT 
    Product,
    extract(YEAR FROM "Date received") AS year,
  --  case
   --     WHEN YEAR("Date received") = 2026 THEN '2026 YTD'
   -- END AS year_label,
    COUNT(*) AS complaints
FROM complaints
WHERE extract(YEAR FROM "Date received") BETWEEN 2000 AND 2025
GROUP BY Product, year --year_label
ORDER BY Product, year DESC;