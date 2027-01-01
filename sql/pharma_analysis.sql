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

SELECT
    Manufacturer,
    COUNT(*) AS Product_Count
FROM medicines
GROUP BY Manufacturer
ORDER BY Product_Count DESC
LIMIT 10;


SELECT
    Manufacturer,
    COUNT(*) AS Product_Count,
    ROUND(AVG(Price_INR), 2) AS Average_Price
FROM medicines
GROUP BY Manufacturer
HAVING COUNT(*) >= 10
ORDER BY Average_Price DESC
LIMIT 10;

SELECT
    Medicine_Name,
    Manufacturer,
    Price_INR
FROM medicines
WHERE Price_INR > (
    SELECT AVG(Price_INR)
    FROM medicines
)
ORDER BY Price_INR DESC;


SELECT
    Medicine_Name,
    Manufacturer,
    Pack_Size,
    Price_INR
FROM medicines
ORDER BY Price_INR DESC
LIMIT 10;


SELECT
    Manufacturer,
    COUNT(*) AS Discontinued_Count
FROM medicines
WHERE Medicine_Status = 'Discontinued'
GROUP BY Manufacturer
ORDER BY Discontinued_Count DESC
LIMIT 10;


SELECT
    Secondary_Composition_Status,
    COUNT(*) AS Total_Medicines
FROM medicines
GROUP BY Secondary_Composition_Status;


SELECT
    Manufacturer,
    COUNT(*) AS Total_Medicines,
    SUM(CASE
        WHEN Medicine_Status = 'Active'
        THEN 1 ELSE 0
    END) AS Active_Medicines,
    SUM(CASE
        WHEN Medicine_Status = 'Discontinued'
        THEN 1 ELSE 0
    END) AS Discontinued_Medicines
FROM medicines
GROUP BY Manufacturer
ORDER BY Total_Medicines DESC
LIMIT 10;