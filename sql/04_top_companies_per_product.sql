-- Business question: Which companies have the highest number of complaints for each product?
SELECT 
    Product,
    Company,
    complaints,
    rank,
FROM (
    SELECT 
    Product,
    Company,
    complaints,
    RANK() OVER (PARTITION BY Product ORDER BY complaints DESC) AS rank
    FROM (
        SELECT 
        Product,
        Company,
        COUNT(*) AS complaints
    FROM complaints
    WHERE EXTRACT(YEAR FROM "Date received") BETWEEN 2000 AND 2025
    GROUP BY Product, Company
) AS complaints_per_company
) RankedComplaints
WHERE rank <= 15
order by Product, rank;

