SELECT Company, COUNT(*) AS complaints
FROM complaints
WHERE Product = 'Credit reporting or other personal consumer reports'
  AND EXTRACT(year FROM "Date received") = 2026
GROUP BY Company
ORDER BY complaints DESC
LIMIT 10;