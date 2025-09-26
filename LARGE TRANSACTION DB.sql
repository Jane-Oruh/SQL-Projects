-- THE BEGINNING OF SCRIPT
-- Uderstanding the Problem and Reqiurements

-- Data Collection and Extraction
--use LARGE_TRANSACTION_DB and create a table

-- checking if the table exists and drop table
DROP TABLE IF EXISTS transaction_records_tb;

-- creating table
CREATE TABLE  IF NOT EXISTS transaction_records_tb(
serial_no INT,
user_id NUMERIC,
event_time TIMESTAMP WITH TIME ZONE,
order_id NUMERIC,
product_id NUMERIC,
category_id NUMERIC,
category_code VARCHAR(50),
brand VARCHAR(20),
price DECIMAL(8,2)
);

--checking table structure
SELECT * FROM transaction_records_tb;

-- import data into table from raw_sql_transaction_record_1
COPY transaction_records_tb 
FROM 'C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\input_files\raw_sql_transaction_record_1.csv'
WITH (FORMAT CSV, HEADER);

--preview data
SELECT * 
FROM transaction_records_tb
LIMIT 10;

-- import data into table from raw_sql_transaction_record_2
COPY transaction_records_tb 
FROM 'C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\input_files\raw_sql_transaction_record_2.csv'
WITH (FORMAT CSV, HEADER);

-- Understanding the data

-- check the total no of rows in the table
SELECT COUNT(*)
FROM transaction_records_tb; 

-- Data Cleaning and Preparation
-- check the total no of rows with NULL VALUES in the table
SELECT COUNT(*)
FROM transaction_records_tb
WHERE user_id IS NULL
OR event_time IS NULL
OR order_id IS NULL
OR product_id IS NULL
OR category_id IS NULL
OR category_code IS NULL
OR brand IS NULL
OR price IS NULL;

--view the transactions record table to confirm the NULL records before TRANSACTION and DELETE
SELECT *
FROM transaction_records_tb
LIMIT 20;

-- initate Start Transaction to effect permanent deletion of NULL VALUES
START TRANSACTION;

-- deletion of NULL Values across the columns
DELETE
FROM transaction_records_tb
WHERE user_id IS NULL
OR event_time IS NULL
OR order_id IS NULL
OR product_id IS NULL
OR category_id IS NULL
OR category_code IS NULL
OR brand IS NULL
OR price IS NULL;

--checking if deletion has been effected on the data
SELECT COUNT(*)
FROM transaction_records_tb
WHERE user_id IS NULL
OR event_time IS NULL
OR order_id IS NULL
OR product_id IS NULL
OR category_id IS NULL
OR category_code IS NULL
OR brand IS NULL
OR price IS NULL;

-- confirming deletion by figures
SELECT COUNT(*)
FROM transaction_records_tb;

-- view the transactions record table to confirm that the NULL Values have been DELETED
SELECT *
FROM transaction_records_tb
LIMIT 10;

COMMIT;

-- create a VIEW TABLE for Data Exploration
CREATE VIEW transaction_record_vw AS (
SELECT user_id,
event_time,
EXTRACT(YEAR FROM event_time) AS year,
EXTRACT(MONTH FROM event_time) AS month,
EXTRACT(DAY FROM event_time) AS day,
TO_CHAR(event_time, 'Day') AS weekday,
EXTRACT(HOUR FROM event_time) AS hour,
order_id,
product_id,
category_id,
category_code,
brand, 
price
FROM transaction_records_tb
);

-- display the structure and content of the new VIEW table created
SELECT *
FROM transaction_record_vw
LIMIT 10;

-- start data exploration and anlysis

-- number of transaction by year
SELECT year,COUNT (*)
FROM transaction_record_vw
GROUP BY year;

-- number of transactions by month
SELECT month,COUNT (*)
FROM transaction_record_vw
WHERE year = 2020
GROUP BY month
ORDER BY month;

-- check daily transactions
SELECT day,COUNT (*)
FROM transaction_record_vw
WHERE year = 2020
GROUP BY day
ORDER BY day;

-- weekday transactions in year 2020
SELECT weekday,COUNT (*)
FROM transaction_record_vw
WHERE year = 2020
GROUP BY weekday
ORDER BY weekday;


# AVERAGE PRICE BY BRAND
# MONTHLY TRANSACTION VOLUME
# TRANSACTION VOLUME OVER TIME 
# TOP PERFORMING BRANDS
# MOST POPULAR CATEGORY
# BEST PERFORMING PRODUCT
# LEAST PERFORMING PRODUCT 
# DISTINCT BRANDS (How many brands are sold?)


-- checking table contents for further exploration and analysis
SELECT *
FROM transaction_record_vw
LIMIT 20;

-- check total brands sold
SELECT count(DISTINCT brand)
FROM transaction_record_vw;

-- 20 best performing brand by Sales figure
SELECT brand, SUM(price) AS sales_per_brand
FROM transaction_record_vw
GROUP BY brand
ORDER BY sales_per_brand DESC
LIMIT 20;

-- brand with the highest variety of products(category_code)
SELECT brand, count(category_code)AS item_varieties
FROM transaction_record_vw
GROUP BY brand
ORDER BY item_varieties DESC
LIMIT 10;

-- calculating average price per brand for 10 best patronized brands
SELECT brand, AVG(price) AS average_price
FROM transaction_record_vw
GROUP BY brand
ORDER BY average_price DESC
LIMIT 10;

-- calculating average price per brand for 10 least patronized brands
SELECT brand, AVG(price) AS average_price 
FROM transaction_record_vw
GROUP BY brand
ORDER BY average_price
LIMIT 10;

-- calculating average price for the top 3 brands with highest variety no of products
SELECT brand, AVG(price) AS average_price
FROM transaction_record_vw
WHERE brand IN ('samsung', 'apple', 'lg')
GROUP BY brand
ORDER BY average_price DESC;

-- checking for max price and min price
SELECT brand, MAX(price) AS Higest_price,MIN(price)
FROM transaction_record_vw
WHERE brand IN ('samsung', 'apple', 'lg')
GROUP BY brand;

-- calculating average price for the top 3 brands with highest variety no of products
SELECT brand, max(price) AS highest_price, min(price) AS least_price
FROM transaction_record_vw
WHERE brand IN ('samsung', 'apple', 'lg')
GROUP BY brand;


-- To find the product with most sales by category in descending order
SELECT category_code, count(*) AS no_of_sales
FROM transaction_record_vw
GROUP BY category_code
ORDER BY no_of_sales DESC
LIMIT 10;

-- To find the best performing smartphone brand
SELECT brand, COUNT(*) AS total_sales
FROM transaction_records_tb
WHERE category_code = 'electronics.smartphone'
GROUP BY brand
ORDER BY total_sales DESC;





--END OF SCRIPT--
