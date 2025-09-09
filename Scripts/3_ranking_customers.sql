SELECT
	*
FROM
	customers;
-- 1. mencari yearly cohort untuk customer 
WITH yearly_cohort AS (
	SELECT
		customer_id,
		min(loyalty_years) OVER(PARTITION BY customer_id) AS cohort_year
	FROM
		customers
)
SELECT
	yc.cohort_year,
	c.preferred_category,
	sum(c.annual_income_k) AS total_income,
	round(avg(c.annual_income_k), 2) AS avg_income,
	count(DISTINCT c.customer_id) AS total_customer
FROM
	customers AS c
INNER JOIN yearly_cohort AS yc ON
	c.customer_id = yc.customer_id
GROUP BY
	yc.cohort_year,
	c.preferred_category
ORDER BY
	total_income DESC;
-- 2. mencari yearly cohort berdasakan customer_ltv
WITH yearly_cohort AS (
	SELECT
		customer_id,
		min(loyalty_years) OVER(PARTITION BY customer_id) AS cohort_year,
		ROUND((spending_score * loyalty_years) * 
              (1 + estimated_savings_k::NUMERIC / NULLIF(annual_income_k, 0)), 0) AS customer_ltv
	FROM
		customers
	GROUP BY
		customer_id
),
cohort_summary AS (
	SELECT
		customer_id,
		cohort_year,
		customer_ltv,
		round(avg(customer_ltv) OVER(PARTITION BY cohort_year), 2) AS avg_cohort_ltv
	FROM
		yearly_cohort
	ORDER BY
		cohort_year,
		customer_id
),
final_cohort AS (
	SELECT
		cohort_year,
		avg_cohort_ltv,
		count(DISTINCT customer_id) AS total_customer
	FROM
		cohort_summary
	GROUP BY
		cohort_year,
		avg_cohort_ltv
	ORDER BY
		cohort_year
)
SELECT
	*,
	LAG(avg_cohort_ltv) OVER(ORDER BY cohort_year) AS prev_cohort_ltv,
	round(100 * (avg_cohort_ltv - LAG(avg_cohort_ltv) OVER(ORDER BY cohort_year)) /
	LAG(avg_cohort_ltv) OVER(ORDER BY cohort_year), 2) AS ltv_changes
FROM
	final_cohort;
-- 3. retention analysis untu mencari customer yg churned atau tidak aktif
WITH retention_analysis AS (
	SELECT
		customer_id,
		preferred_category,
		loyalty_years,
		ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY loyalty_years DESC) AS rn,
		min(loyalty_years) OVER(PARTITION BY customer_id) AS cohort_year
	FROM
		customers
	GROUP BY
		customer_id,
		preferred_category,
		loyalty_years
),
churned_customer AS (
	SELECT
		customer_id,
		preferred_category,
		loyalty_years AS last_periode,
		CASE
			WHEN loyalty_years < (
				SELECT
					max(loyalty_years)
				FROM
					customers
			) THEN 'churned'
			ELSE 'active'
		END AS customer_status,
		cohort_year
	FROM
		retention_analysis
	WHERE
		rn = 1
	ORDER BY
		loyalty_years DESC
)
SELECT 
	cohort_year,
	customer_status,
	last_periode,
	sum(count(*)) OVER(PARTITION BY cohort_year) AS total_customers,
	round(count(*)::NUMERIC / sum(count(*)) OVER(PARTITION BY cohort_year)* 100 , 2) AS pct_status
FROM
	churned_customer
GROUP BY
	cohort_year,
	customer_status,
	last_periode
ORDER BY
	cohort_year,
	customer_status;
