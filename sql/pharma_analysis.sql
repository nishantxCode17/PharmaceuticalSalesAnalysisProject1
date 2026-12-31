CREATE DATABASE IF NOT EXISTS pharma_analysis;
USE pharma_analysis;
USE pharma_analysis;

SELECT COUNT(*) AS Total_Medicines
FROM medicines;

USE pharma_analysis;

DESCRIBE medicines;


ALTER TABLE pharma_analysis.medicines
MODIFY COLUMN Medicine_Status VARCHAR(20);

DESCRIBE pharma_analysis.medicines;


SELECT COUNT(*) AS Total_Medicines
FROM pharma_analysis.medicines;

SELECT * FROM medicines
LIMIT 10;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Medicine_ID) AS Unique_IDs
FROM medicines;

SELECT
    ROUND(AVG(Price_INR), 2) AS Average_Price,
    MIN(Price_INR) AS Minimum_Price,
    MAX(Price_INR) AS Maximum_Price
FROM medicines;

SELECT
    Medicine_Status,
    COUNT(*) AS Total_Medicines,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM medicines), 2
    ) AS Percentage
FROM medicines
GROUP BY Medicine_Status;

SELECT
    Price_Category,
    COUNT(*) AS Medicine_Count,
    ROUND(AVG(Price_INR), 2) AS Average_Price
FROM medicines
GROUP BY Price_Category
ORDER BY Medicine_Count DESC;