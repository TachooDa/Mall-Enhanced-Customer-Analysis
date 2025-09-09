CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,       -- auto increment di PostgreSQL
    gender VARCHAR(10),
    age SMALLINT CHECK (age >= 0),        -- umur jarang di atas 200
    annual_income_k NUMERIC(10,2),        -- bisa pecahan, ribuan USD
    spending_score SMALLINT,
    age_group VARCHAR(20),
    estimated_savings_k NUMERIC(12,2),    -- bisa pecahan
    credit_score SMALLINT,
    loyalty_years SMALLINT,
    preferred_category VARCHAR(50)
);


-- load scrip untuk PGAdmin
\copy customers FROM 'C:\Users\USER\Documents\Data Analyst Course\dataset\Excel\Mall_Customers_Enhanced.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

-- check
SELECT 
	*
FROM customers

-- =======================================================
-- 📌 Dimension (kunci analisis)
-- Dimensi adalah kolom yang dipakai untuk mengelompokkan (grouping), filter, atau kategori.
-- gender → jenis kelamin customer
-- age_group → kelompok umur (misal: 20–30, 30–40)
-- preferred_category → kategori produk yang disukai
-- loyalty_years → lama menjadi member (bisa dijadikan dimensi waktu loyalitas)
-- credit_score (opsional, bisa dikategorikan jadi range skor)
-- 👉 Dimensi biasanya berupa kategori atau deskripsi, bukan angka mentah.
--
-- 📌 Measure / Metric (nilai analisis)
-- Metrik adalah nilai numerik yang bisa dihitung dengan SUM, AVG, COUNT, dsb.
-- annual_income_k → total/average income
-- estimated_savings_k → total/average savings
-- spending_score → rata-rata skor spending (1–100)
-- age → rata-rata umur customer
-- customer_id → bisa dihitung jumlah customer (COUNT)
-- =======================================================