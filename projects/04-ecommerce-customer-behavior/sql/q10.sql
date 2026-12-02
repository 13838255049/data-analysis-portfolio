SELECT age_group,
       COUNT(*) AS customers,
       SUM(purchase_amount) AS total_revenue,
       ROUND(AVG(purchase_amount), 2) AS average_revenue_per_customer
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;