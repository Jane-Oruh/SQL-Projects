-- Codes to Drop and Create Database as needed
DROP DATABASE IF EXISTS SEPN_charges_db;
CREATE DATABASE SEPN_charges_db;

-- CREATING THE FIRST TABLE
-- Creating the sepn_charges_2022_23_table
DROP TABLE IF EXISTS sepn_charges_2022_23_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2022_23_tb(
	cust_name VARCHAR(10) NOT NULL,
    import_Super_Red_charge DECIMAL(8,3) DEFAULT 0,
    import_fixed_charge DECIMAL(8,2) DEFAULT 0,
	Export_Super_Red_charge DECIMAL(8,3) DEFAULT 0,
    Export_fixed_charge DECIMAL(8,2),
    PRIMARY KEY(cust_name)
);
-- Confirming successful creation of sepn_charges_2022_23_tb table
SELECT *
FROM sepn_charges_2022_23_tb
LIMIT 5;

-- Importing the CSV data into the table
-- Empty the table first
TRUNCATE TABLE sepn_charges_2022_23_tb;

-- Drop primary key
ALTER TABLE sepn_charges_2022_23_tb DROP PRIMARY KEY;

-- Loading the CSV file
LOAD DATA INFILE "C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2022_23.csv"
INTO TABLE sepn_charges_2022_23_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Displaying the total number of records in the table
SELECT COUNT(*) -- Using count function is faster
FROM sepn_charges_2022_23_tb;

-- Displaying the first 5 records in the table
SELECT * -- Select the entire records
FROM sepn_charges_2022_23_tb
LIMIT 5; 

-- CREATING THE SECOND TABLE --
-- Creating the sepn_charges_2023_24_table
DROP TABLE IF EXISTS sepn_charges_2023_24_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2023_24_tb(
	cust_name VARCHAR(10) NOT NULL,
    Residual_Charging_Band SMALLINT,
    import_Super_Red_charge DECIMAL(8,3) DEFAULT 0,
    import_fixed_charge DECIMAL(8,2) DEFAULT 0,
	Export_Super_Red_charge DECIMAL(8,3) DEFAULT 0,
    Export_fixed_charge DECIMAL(8,2),
    PRIMARY KEY(cust_name)
);

-- Confirming successful creation of sepn_charges_2023_24_tb table
SELECT *
FROM sepn_charges_2023_24_tb;

-- Importing the CSV data into the table
-- Empty the second first
TRUNCATE TABLE sepn_charges_2023_24_tb;

-- Drop primary key
ALTER TABLE sepn_charges_2023_24_tb DROP PRIMARY KEY;

-- Loading the CSV file
LOAD DATA INFILE "C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2023_24.csv"
INTO TABLE sepn_charges_2023_24_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Displaying the total number of records in the table
SELECT COUNT(*) -- Using count function is faster
FROM sepn_charges_2023_24_tb;

-- Displaying the first 5 records in the table
SELECT * -- Select the entire records
FROM sepn_charges_2023_24_tb
LIMIT 5; 

-- CREATING THE THIRD TABLE
-- Creating the sepn_charges_2024_25_table
DROP TABLE IF EXISTS sepn_charges_2024_25_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2024_25_tb(
	cust_name VARCHAR(10) NOT NULL,
    Residual_Charging_Band SMALLINT,
    import_Super_Red_charge DECIMAL(8,3) DEFAULT 0,
    import_fixed_charge DECIMAL(8,2) DEFAULT 0,
	Export_Super_Red_charge DECIMAL(8,3) DEFAULT 0,
    Export_fixed_charge DECIMAL(8,2),
    PRIMARY KEY(cust_name)
);

-- Confirming successful creation of sepn_charges_2022_23_tb table
SELECT *
FROM sepn_charges_2024_25_tb;

-- Importing the CSV data into the table
-- Empty the second first
TRUNCATE TABLE sepn_charges_2024_25_tb;

-- Drop primary key
ALTER TABLE sepn_charges_2024_25_tb DROP PRIMARY KEY;

-- Loading the CSV file
LOAD DATA INFILE "C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2024_25.csv"
INTO TABLE sepn_charges_2024_25_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Displaying the total number of records in the table
SELECT COUNT(*) -- Using count function is faster
FROM sepn_charges_2023_24_tb;

-- Displaying the first 5 records in the table
SELECT * -- Select the entire records
FROM sepn_charges_2024_25_tb
LIMIT 5; 

-- Extracting the residual band of 2023_24 and
-- Import charges of each of the three tables
SELECT sepn_23.cust_name as sepn_23_cust_name,
       sepn_23.Residual_Charging_Band as sepn_23_rcb,
       sepn_22.Import_fixed_charge as sepn_22_ifc,
       sepn_23.Import_fixed_charge as sepn_23_ifc,
       sepn_24.Import_fixed_charge as sepn_24_ifc
FROM sepn_charges_2024_25_tb as sepn_24,
     sepn_charges_2022_23_tb as sepn_22,
     sepn_charges_2023_24_tb as sepn_23
WHERE 1=1
      AND sepn_23.cust_name = sepn_22.cust_name
      AND sepn_23.cust_name = sepn_24.cust_name;
      
-- CREATING A TEMPORARY TABLE (VIEW) FOR IFC AND AFC
DROP VIEW IF EXISTS Full_3_years_Charges_vw;

CREATE VIEW Full_3_years_Charges_vw AS
SELECT sepn_23.cust_name as sepn_23_cust_name,
       sepn_23.Residual_Charging_Band as sepn_23_rcb,
       sepn_22.Import_fixed_charge as sepn_22_ifc,
       sepn_23.Import_fixed_charge as sepn_23_ifc,
       sepn_24.Import_fixed_charge as sepn_24_ifc,
	   round((sepn_22.Import_fixed_charge/100),2)*365 as sepn_22_afc,
       round((sepn_23.Import_fixed_charge/100),2)*365 as sepn_23_afc,
       round((sepn_24.Import_fixed_charge/100),2)*365 as sepn_24_afc
  FROM sepn_charges_2023_24_tb as sepn_23,
       sepn_charges_2022_23_tb as sepn_22,
       sepn_charges_2024_25_tb as sepn_24
WHERE 1=1
      AND sepn_23.cust_name = sepn_22.cust_name
      AND sepn_23.cust_name = sepn_24.cust_name;
      
-- Viewing the temporary table created
SELECT *
FROM Full_3_years_Charges_vw;

-- EXPORTING THE Full_3_years_Charges_tb AS CSV FILE
(
SELECT 'sepn_23_cust_name', 'sepn_23_rcb', 'sepn_22_ifc', 'sepn_23_ifc', 'sepn_24_ifc', 'sepn_22_afc', 'sepn_23_afc', 'sepn_24_afc'
UNION 
SELECT sepn_23_cust_name, sepn_23_rcb, sepn_22_ifc, sepn_23_ifc, sepn_24_ifc, sepn_22_afc, sepn_23_afc, sepn_24_afc
FROM full_3_years_charges_vw
)
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/output_files/Full_3_years_Charges_tb.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n';

-- AGGREGATING THE CHARGES BASED ON BAND
SELECT sepn_23_rcb AS RCB, SUM(sepn_22_afc), SUM(sepn_23_afc), SUM(sepn_24_afc)
FROM Full_3_years_Charges_vw
WHERE sepn_23_rcb != 0
GROUP BY RCB
ORDER BY RCB;

-- END OF SCRIPT ---
			
