-- Average sales with and without a promotion
SELECT Promo,
       COUNT(*) AS open_days,
       ROUND(AVG(Sales), 0) AS avg_sales
FROM sales
WHERE Open = 1 AND Sales > 0
GROUP BY Promo;