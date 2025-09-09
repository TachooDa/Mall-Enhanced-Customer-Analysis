SELECT
	customer_id,
	loyalty_years,
	round((spending_score * loyalty_years) * (1 + estimated_savings_k / annual_income_k), 2) AS customer_ltv
FROM
	customers;
-- 1. Siapa 10 customer dengan Lifetime Value (LTV) tertinggi, dan apa ciri-ciri mereka?
WITH cust_ltv AS (
	SELECT
		customer_id,
		loyalty_years,
		preferred_category,
		ROUND((spending_score * loyalty_years) * 
              (1 + estimated_savings_k::NUMERIC / NULLIF(annual_income_k, 0)), 0) AS customer_ltv
	FROM
		customers
),
vip_segment AS (
	SELECT
		customer_id,
		loyalty_years,
		preferred_category,
		customer_ltv,
		round(avg(customer_ltv) OVER(), 2)AS avg_cust_ltv
	FROM
		cust_ltv
)
SELECT
		*,
		CASE 
			WHEN customer_ltv >= 900 THEN 'VIP-Customer'
		WHEN customer_ltv BETWEEN 500 AND 899 THEN 'Pref-customer'
		WHEN customer_ltv BETWEEN 200 AND 499 THEN 'Reg-Customer'
		ELSE 'low-value-customer'
	END AS customer_segment
FROM
	vip_segment
ORDER BY
	customer_ltv DESC;
-- 2. Apakah customer dengan loyalty years lebih tinggi juga punya spending score lebih tinggi ?
SELECT 
	loyalty_years,
	round(avg(spending_score), 2) AS avg_spending_score,
	count(DISTINCT customer_id) AS total_customer
FROM
	customers
GROUP BY
	loyalty_years
ORDER BY
	avg_spending_score DESC;
-- 3. Bagaimana segmentasi customer untuk spending score tertinggi berdasarkan preferred category (3)
WITH base_query AS (
	SELECT
		customer_id,
		preferred_category,
		spending_score
	FROM
		customers
),
aggregation AS (
	SELECT
		count(DISTINCT customer_id) AS total_customers,
		preferred_category,
		round(avg(spending_score), 2) AS avg_spending_score,
		sum(spending_score) AS total_spending
	FROM
		base_query
	GROUP BY
		preferred_category
)
SELECT
	*,
	CASE
		WHEN total_spending > 3000 THEN 'Profit'
		WHEN total_spending BETWEEN 1000 AND 2999 THEN 'Moderately profit'
		ELSE 'non-profit'
	END AS spending_dist
FROM
	aggregation
ORDER BY
	total_spending DESC;
-- 4. apakah gender atau age group tertentu punya spending score lebih tinggi
-- dibanding yang lain
WITH base_query AS (
	SELECT
		customer_id,
		gender,
		age_group,
		spending_score
	FROM
		customers
),
aggregation AS (
	SELECT
		gender,
		age_group,
		sum(spending_score) AS total_spending_score,
		round(avg(spending_score), 2) avg_spending,
		count(DISTINCT customer_id) AS total_customers
	FROM
		base_query
	GROUP BY
		age_group,
		gender
)
SELECT
	*,
	CASE
		WHEN avg_spending > 60 THEN 'High Spend'
		WHEN avg_spending BETWEEN 40 AND 59 THEN 'Medium Spend'
		ELSE 'Low Spend'
	END AS spending_segment
FROM
	aggregation
ORDER BY
	avg_spending DESC;
-- 5. Seberapa besar pengaruh annual income dan estimated savings
-- terhadap spending score ?
WITH base_query AS (
	SELECT
		customer_id,
		annual_income_k,
		estimated_savings_k,
		spending_score
	FROM
		customers
)
SELECT
	count(DISTINCT customer_id) AS total_customer,
	 CORR(annual_income_k, spending_score) AS corr_income_spending,
	CORR(estimated_savings_k, spending_score) AS corr_savings_spending
FROM
	base_query;
-- 6. mencari kategori yang memiliki customer dengan total  income dan average estimated savings tertinggi
WITH rec_cat AS (
	-- category recomendation
	SELECT
		customer_id,
		preferred_category,
		annual_income_k,
		estimated_savings_k
	FROM
		customers
),
aggregation AS (
	SELECT
		preferred_category,
		count(DISTINCT customer_id) AS total_customer,
		round(sum(annual_income_k), 2) AS total_income,
		round(avg(estimated_savings_k), 2) AS avg_savings
	FROM
		rec_cat
	GROUP BY
		preferred_category
)
SELECT
	*,
		CASE
			WHEN total_income >= 5000 THEN ' Premium'
		WHEN total_income BETWEEN 2500 AND 4999 THEN 'Mid-tier'
		ELSE 'budget'
	END AS category_segment,
	ROUND(total_income * 100.0 / SUM(total_income) OVER(), 2) AS pct_income
FROM
	aggregation
ORDER BY
	total_income DESC;
-- 7. Apakah ada hubungan antara credit score dengan spending score
WITH base_query AS (
	SELECT
		customer_id,
		credit_score,
		spending_score
	FROM
		customers
)
SELECT
	count(DISTINCT customer_id) AS total_customers,
	CORR(credit_score, spending_score) AS corr_credit_spending
	-- untuk mencari perbandingan corr()
FROM
	base_query;
-- 8. siapa gender dan umur yg memiliki income dan spend tertinggi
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
;
