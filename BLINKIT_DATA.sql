CREATE DATABASE blinkit;
USE blinkit;
SELECT * FROM blinkit_data;
SELECT COUNT(*) FROM blinkit_data;

UPDATE blinkit_data
SET ItemFatContent =
CASE 
WHEN ItemFatContent IN('LF','low fat') THEN 'Low Fat'
WHEN ItemFatContent ='reg' THEN 'Regular'
ELSE ItemFatContent 
END;

SELECT DISTINCT(ItemFatContent) FROM blinkit_data;


-- KPI'S --
-- 1.TOTAL SALES 
SELECT SUM(Sales) AS Total_Sales
FROM blinkit_data;

-- 2. AVERAGE SALES
SELECT CAST(AVG(Sales) AS DECIMAL(10,0)) AS Average_Sales
FROM blinkit_data;

-- 3. NO OF ITEMS
SELECT COUNT(*) AS No_Of_Items
 FROM blinkit_data;
 
-- 4.AVERAGE RATINGS
SELECT  CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_data;

--      GRANULAR REQUIREMENTS -----

-- 1.TOTAL SALES BY FAT CONTENT

SELECT ItemFatContent, 
              CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
              CAST(AVG(Sales) AS DECIMAL(10,0)) AS Average_Sales,
              COUNT(*) AS No_Of_Items,
              CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating              
FROM blinkit_data
GROUP BY ItemFatContent
ORDER BY Total_Sales DESC;

-- 2. TOTAL SALES BY ITEM TYPE

SELECT ItemType,
          CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
              CAST(AVG(Sales) AS DECIMAL(10,0)) AS Average_Sales,
              COUNT(*) AS No_Of_Items,
              CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating              
FROM blinkit_data
GROUP BY ItemType
ORDER BY Total_Sales DESC;

-- 3. FAT CONTENT BY OUTLET FOR TOTAL SALES 

SELECT 
    OutletLocationType,
    IFNULL(
        ROUND(SUM(CASE WHEN ItemFatContent = 'Low Fat' 
              THEN Sales ELSE 0 END), 2), 0
    ) AS LowFat,
    IFNULL(
        ROUND(SUM(CASE WHEN ItemFatContent = 'Regular' 
              THEN Sales ELSE 0 END), 2), 0
    ) AS Regular
FROM blinkit_data
GROUP BY OutletLocationType
ORDER BY OutletLocationType;

-- 4.TOTAL SALES BY OUTLET ESTABLISHMENT YEAR

 SELECT OutletEstablishmentYear,
                 CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
			  CAST(AVG(Sales) AS DECIMAL(10,0)) AS Average_Sales,
              COUNT(*) AS No_Of_Items,
              CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating 
 FROM blinkit_data
 GROUP BY OutletEstablishmentYear
 ORDER BY OutletEstablishmentYear;
 
 -- 5. PERCENTAGE OF SALES BY OUTLET SIZE
 
 SELECT OutletSize,
          CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
          CAST((SUM(Sales)*100/ SUM(SUM(Sales)) OVER())AS DECIMAL (10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY OutletSize
ORDER BY Total_Sales DESC;
 
  
 

