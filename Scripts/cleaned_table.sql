SELECT * FROM customers;

-- cek duplicate data
WITH duplic AS (
SELECT 
	*,
	row_number() over(PARTITION BY gender, age, annual_income_k, spending_score ORDER BY customer_id) AS dupl
FROM customers
)
SELECT *
FROM duplic 
WHERE dupl >= 1;
/*
	Conclusion : dari pengecekan duplicate, dari 200 rows data tidak ditemukan data yang sama mulai dari value metrix dan dimensi nya alias (0)
*/

-- cek null values
-- setelah memfilter di excel ditemukan terdapat null atau blank value berada di column age_group sejumlah 4 null/blank values
SELECT
	*,
	count(customer_id) AS total
FROM customers
WHERE age_group IS NULL
GROUP BY customer_id ;
-- update karena kolumn age mengindikasikan umur nya rata-rata di 18 tahun makan data untuk age_group akan 
-- di validasi untuk di rentang 18-25
UPDATE customers
SET age_group = CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 50 THEN '36-50'
    WHEN age BETWEEN 51 AND 65 THEN '51-65'
    WHEN age > 65 THEN '65+'
END
WHERE age_group IS NULL;

-- cek gender
SELECT DISTINCT age, gender FROM customers
