SELECT
	*
FROM
	customers;
-- 1 mencari change over time untuk customer
WITH stats_tahunan AS (
	SELECT
		loyalty_years,
		sum(annual_income_k) AS total_income,
		count(DISTINCT customer_id) AS total_customers,
		sum(spending_score) AS total_spending
	FROM
		customers
	GROUP BY
		loyalty_years
)
SELECT
	loyalty_years,
	total_income,
	LAG(total_income) OVER(ORDER BY loyalty_years) AS prev_income,
	
	round((total_income - LAG(total_income) OVER(ORDER BY loyalty_years))
	/ NULLIF(LAG(total_income) OVER(ORDER BY loyalty_years), 0) * 100 , 2
	) AS growth_income_pct,
	
	total_customers,
	LAG(total_customers) OVER(ORDER BY loyalty_years) AS prev_customers,
	round((total_customers - LAG(total_customers) OVER(ORDER BY loyalty_years))
	/ NULLIF(LAG(total_customers) OVER(ORDER BY loyalty_years), 0)* 100, 2
	) AS growth_cust_pct,
	
	total_spending,
	 LAG(total_spending) OVER (
	ORDER BY
		loyalty_years
	) AS prev_spending,
	ROUND(
        (total_spending - LAG(total_spending) OVER (ORDER BY loyalty_years)) 
        / NULLIF(LAG(total_spending) OVER (ORDER BY loyalty_years), 0) * 100, 2
    ) AS spending_growth_pct
FROM
	stats_tahunan
ORDER BY
	loyalty_years;
-- siapa gender dan umur yg memiliki income dan spend terbesar 
SELECT
	*
FROM
	(
		SELECT
			gender,
			age,
			count(DISTINCT customer_id) AS total_customer,
			max(annual_income_k) AS income_terbesar,
			max(spending_score) AS spend_terbesar,
			RANK() OVER(ORDER BY max(spending_score) DESC, max(annual_income_k) DESC) AS rn
		FROM
			customers
		GROUP BY
			age,
			gender
	)t
ORDER BY
	income_terbesar DESC;
