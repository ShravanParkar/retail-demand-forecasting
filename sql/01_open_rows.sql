-- How many rows are open days with sales above zero?
SELECT COUNT(*) AS n
FROM sales
WHERE Open = 1 AND Sales > 0;