
/* ZARA Data Analysis */

/* TABLE */
SELECT *
FROM Zara_sales_EDA

/* ROWS Before Cleaning */
SELECT COUNT(*)
FROM Zara_sales_EDA

/*	Identifying the NULLS, Duplicates, Blanks and Negatives 
	Cleaning the Data */

/* Identifying NULLS */
SELECT *
FROM Zara_sales_EDA
WHERE Product_Position IS NULL
	OR Promotion IS NULL
	OR Product_Category IS NULL
	OR Seasonal IS NULL
	OR Sales_Volume IS NULL
	OR brand IS NULL
	OR url IS NULL
	OR name IS NULL
	OR description IS NULL
	OR price IS NULL
	OR  currency IS NULL
	OR terms IS NULL
	OR section IS NULL 
	OR season IS NULL
	OR material IS NULL
	OR origin IS NULL

/* Removing ROWS containing NULLS */

DELETE FROM Zara_sales_EDA
WHERE Product_Position IS NULL
	OR Promotion IS NULL
	OR Product_Category IS NULL
	OR Seasonal IS NULL
	OR Sales_Volume IS NULL
	OR brand IS NULL
	OR url IS NULL
	OR name IS NULL
	OR description IS NULL
	OR price IS NULL
	OR  currency IS NULL
	OR terms IS NULL
	OR section IS NULL 
	OR season IS NULL
	OR material IS NULL
	OR origin IS NULL

	/* Identifying Blanks and Negative Values */

SELECT *
FROM Zara_sales_EDA
WHERE Product_Position = ' '
	OR Sales_Volume = ' '
	OR Product_Category = ' '
	OR brand = ' '
	OR url = ' '
	OR name = ' '
	OR description = ' '
	OR price = ' '
	OR  currency = ' '
	OR terms = ' '
	OR section = ' ' 
	OR season = ' '
	OR material = ' '
	OR origin = ' '

SELECT * 
FROM Zara_sales_EDA
WHERE Sales_Volume <= 0
	OR price <= 0
	OR Seasonal < 0
	OR Promotion < 0

	/* Checking Distinct Values to check duplicates or errors */

SELECT DISTINCT Origin
FROM Zara_sales_EDA;
SELECT DISTINCT Promotion
FROM Zara_sales_EDA;
SELECT DISTINCT Seasonal
FROM Zara_sales_EDA;
SELECT DISTINCT terms
FROM Zara_sales_EDA;
SELECT DISTINCT section
FROM Zara_sales_EDA;
SELECT DISTINCT season
FROM Zara_sales_EDA;
SELECT DISTINCT material
FROM Zara_sales_EDA;


	/* Checking Duplicates in primary key */

SELECT Product_ID , COUNT(Product_ID)
FROM Zara_sales_EDA
GROUP BY Product_ID
HAVING COUNT(Product_ID)>1

	/* Triming the extra space */
UPDATE Zara_sales_EDA
SET Product_Position = TRIM(Product_Position);

UPDATE Zara_sales_EDA
SET url = TRIM(url);

UPDATE Zara_sales_EDA
SET name = TRIM(name);

UPDATE Zara_sales_EDA
SET description = TRIM(description);

/* Checking the Outliers */

SELECT TOP 10 price
FROM Zara_sales_EDA
ORDER BY price ASC

SELECT TOP 10 price
FROM Zara_sales_EDA
ORDER BY price DESC

SELECT TOP 10 Sales_Volume
FROM Zara_sales_EDA
ORDER BY Sales_Volume ASC

SELECT TOP 10 Sales_Volume
FROM Zara_sales_EDA
ORDER BY Sales_Volume DESC

/* ROWS After Cleaning */
SELECT COUNT(*)
FROM Zara_sales_EDA


/* ANALYSIS OF THE DATA */

/* Total Products */
SELECT COUNT(Product_ID)
FROM Zara_sales_EDA

/* Total Sales */
SELECT SUM(Sales_Volume)
FROM Zara_sales_EDA

/* Average Sales */
SELECT AVG(Sales_Volume)
FROM Zara_sales_EDA

/* Top 10 Products with higest sales */
SELECT TOP 10 terms, description, Sales_Volume
FROM Zara_sales_EDA
ORDER BY Sales_Volume DESC


/* Manufacturers and Supliers by Sales Volume */
SELECT SUM(Sales_Volume) AS Total_Sales, origin
FROM Zara_sales_EDA
GROUP BY origin
ORDER BY Total_Sales DESC

/* Highest to Lowest Clothing terms volume */
SELECT terms, COUNT(terms) AS count_terms
FROM Zara_sales_EDA
GROUP BY terms
ORDER BY count_terms DESC

/* Section hold highest sales volume */
SELECT section, SUM(Sales_Volume) AS Total_Sales
FROM Zara_sales_EDA
GROUP BY section

/* Season hold highest sales volume */
SELECT season, SUM(Sales_Volume) AS Total_Sales
FROM Zara_sales_EDA
GROUP BY season
ORDER BY Total_Sales DESC

/* Promotion effect on sales origin vice */
SELECT origin, Promotion, SUM(Sales_Volume) AS Total_Sales
FROM Zara_sales_EDA
GROUP BY origin, Promotion
ORDER BY origin, Total_Sales DESC

/* Most expensive products */
SELECT TOP 10 terms AS Category, description, ROUND(price,0) AS Price
FROM Zara_sales_EDA
ORDER BY price DESC

/*Revenue by Category*/
SELECT
    Product_Category,
    SUM(price * Sales_Volume) AS Revenue
FROM Zara_sales_EDA
GROUP BY Product_Category
ORDER BY Revenue DESC;

/*Revenue by Category by origin*/
SELECT origin,
    Product_Category,
    SUM(price * Sales_Volume) AS Revenue
FROM Zara_sales_EDA
GROUP BY   Product_Category,origin
ORDER BY Revenue DESC;


