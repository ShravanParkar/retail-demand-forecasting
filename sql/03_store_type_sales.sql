-- Stores, open store-days and average sales by store type
SELECT st.StoreType,
       COUNT(DISTINCT st.Store) AS stores,
       COUNT(*) AS open_days,
       ROUND(AVG(s.Sales), 0) AS avg_sales
FROM sales AS s
JOIN stores AS st ON s.Store = st.Store
WHERE s.Open = 1 AND s.Sales > 0
GROUP BY st.StoreType
ORDER BY avg_sales DESC;