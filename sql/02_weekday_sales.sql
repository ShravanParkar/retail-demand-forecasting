-- Average sales per weekday (1 = Monday ... 7 = Sunday), open days only
SELECT DayOfWeek,
       ROUND(AVG(Sales), 0) AS avg_sales
FROM sales
WHERE Open = 1 AND Sales > 0
GROUP BY DayOfWeek
ORDER BY DayOfWeek;