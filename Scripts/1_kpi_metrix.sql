SELECT
	count(DISTINCT customer_id)
FROM
	customers;
-- exploratory data analysis
-- 1. mencari total customer (unique)
SELECT
	count(DISTINCT customer_id) AS total_customer
FROM
	customers;
-- 2. jumlah customer berdasarkan gender dan avg umur
SELECT
	gender,
	round(avg(age), 2) AS avg_age,
	count(DISTINCT customer_id) AS total_customer
FROM
	customers
GROUP BY
	gender
ORDER BY
	avg_age DESC;
-- 3. Kategori produk mana yang punya basis customer dengan income terbesar
SELECT
	preferred_category,
	count(DISTINCT customer_id) AS total_customer,
	round(sum(annual_income_k), 2) AS total_annual_income,
	round(avg(annual_income_k), 2) AS avg_annual_income,
	round(sum(annual_income_k)*100.0 /
	(SELECT sum(annual_income_k) FROM customers),2) AS pct_income
FROM
	customers
GROUP BY
	preferred_category
ORDER BY
	total_annual_income DESC;
-- 4. Kategori mana yang paling potensial untuk meningkatkan loyalitas karena customer merasa ada savings (penghematan)?
SELECT
	preferred_category,
	count(DISTINCT customer_id) AS total_customer,
	round(sum(estimated_savings_k), 0) AS total_esk,
	round(avg(estimated_savings_k), 2) AS avg_esk,
	round(sum(estimated_savings_k)* 100.0/
	(SELECT sum(estimated_savings_k) FROM customers),2) AS pct_esk
FROM
	customers
GROUP BY
	preferred_category
ORDER BY
	total_esk DESC;
-- 5. Segmen umur-gender mana yang potensial untuk produk tabungan/investasi?
SELECT
	gender,
	age_group,
	round(sum(estimated_savings_k),2) AS total_savings,
	round(avg(estimated_savings_k),2) AS avg_savings,
	ROUND(avg((estimated_savings_k / annual_income_k)) * 100, 2) AS savings_ratio_pct,
	count(DISTINCT customer_id) AS total_customers
FROM
	customers
GROUP BY
	gender,
	age_group
ORDER BY
	avg_savings DESC;
--6. berapa posible purhcase power untuk masing-masing customers (4)
SELECT
	gender,
	age_group,
	preferred_category,
	round(sum(annual_income_k + estimated_savings_k), 0) AS pos_purchase_power,
	count(DISTINCT customer_id) AS total_customer
FROM
	customers
GROUP BY
	age_group,
	preferred_category,
	gender
ORDER BY
	pos_purchase_power DESC;
-- 7. cek siapa customer yg memiliki spending score, credit score tertingi
WITH ranked AS (
	SELECT
		gender,
		customer_id,
		spending_score,
		credit_score,
		RANK() OVER(ORDER BY spending_score DESC) AS rank_spend,
		RANK() OVER(ORDER BY credit_score DESC) AS rank_credit
	FROM
		customers
)
SELECT
	*
FROM
	ranked
WHERE
	rank_spend = 1
	OR rank_credit = 1;
-- 8. customer dengan spending score tertinggi
SELECT
	customer_id,
	gender,
	spending_score AS high_spend_score
FROM
	customers
WHERE
	spending_score = (
		SELECT
			max(spending_score)
		FROM
			customers
	);
-- customer dengan credit score tertinggi
SELECT
	customer_id,
	gender,
	spending_score,
	credit_score AS h_credsit_score
FROM
	customers
WHERE
	credit_score = (
		SELECT
			max(credit_score)
		FROM
			customers
	)
ORDER BY
	spending_score DESC;
-- 9. category rekomendasi berdasarkan spending score tertinggi
SELECT 
	preferred_category,
	max(spending_score) AS max_spending_score,
	count(DISTINCT customer_id) AS total_customers
FROM
	customers
GROUP BY
	preferred_category
ORDER BY
	max_spending_score DESC;
-- 10. category dengan avg atau max annual income dan estimated saving tertinggi
SELECT
	preferred_category,
	max(annual_income_k) AS max_income,
	round(avg(annual_income_k), 2) AS avg_income,
	max(estimated_savings_k) AS max_savings,
	round(avg(estimated_savings_k), 2) AS avg_savings,
	count(DISTINCT customer_id) AS total_customer
FROM
	customers
GROUP BY
	preferred_category
ORDER BY
	avg_income DESC;
-- dengan cte
-- 11. Gap Analysis (khususnya income gap & savings gap).
WITH base_query AS (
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
		count(DISTINCT customer_id) total_customer,
		max(annual_income_k) AS max_income,
		round(avg(annual_income_k), 2) AS avg_income,
		max(estimated_savings_k) AS max_savings,
		round(avg(estimated_savings_k), 2) AS avg_savings
	FROM
		base_query
	GROUP BY
		preferred_category
)
SELECT 
	preferred_category,
	total_customer,
	max_income,
	avg_income,
	round((max_income - avg_income) / avg_income * 100, 2) AS pct_income,
	max_savings,
	avg_savings,
	round((max_savings - avg_savings) / avg_savings * 100, 2) AS pct_savings
FROM
	aggregation
ORDER BY
	pct_income DESC,
	pct_savings DESC;
