-- Which companies most often fail to respond to complaints in a timely manner with grear than 500 complaints?
select 
    Product,
    Company,
    COUNT(*) AS complaints,
    SUM(CASE WHEN "Timely response?" =  false THEN 1 ELSE 0 END) AS untimely_responses,
    (100.0 * SUM(CASE WHEN "Timely response?" =  false THEN 1 ELSE 0 END) / COUNT(*)) AS untimely_rate
from complaints
where EXTRACT(YEAR FROM "Date received") BETWEEN 2000 AND 2025
group by Product, Company
having COUNT(*) >= 500
order by Product, untimely_rate desc;