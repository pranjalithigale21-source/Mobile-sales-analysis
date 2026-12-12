

-- Overall totals
SELECT
		SUM(units) AS total_units_sold,
		SUM(COALESCE(revenue, units * price)) AS total_revenue
FROM mobile_sales
WHERE units IS NOT NULL
	AND COALESCE(revenue, units * price) IS NOT NULL;

-- Brand performance
SELECT
		brand,
		SUM(COALESCE(revenue, units * price)) AS total_revenue,
		SUM(units) AS total_units_sold
FROM mobile_sales
WHERE brand IS NOT NULL
	AND units IS NOT NULL
	AND COALESCE(revenue, units * price) IS NOT NULL
GROUP BY brand
ORDER BY total_revenue DESC;

-- Top 10 models by revenue
SELECT
		model,
		SUM(COALESCE(revenue, units * price)) AS total_revenue
FROM mobile_sales
WHERE model IS NOT NULL
	AND units IS NOT NULL
	AND COALESCE(revenue, units * price) IS NOT NULL
GROUP BY model
ORDER BY total_revenue DESC
LIMIT 10;

-- Monthly revenue
SELECT
		DATE_TRUNC('month', date) AS month,
		SUM(COALESCE(revenue, units * price)) AS total_revenue
FROM mobile_sales
WHERE date IS NOT NULL
	AND units IS NOT NULL
	AND COALESCE(revenue, units * price) IS NOT NULL
GROUP BY DATE_TRUNC('month', date)
ORDER BY month;
