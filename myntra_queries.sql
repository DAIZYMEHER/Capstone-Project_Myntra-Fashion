select * from myntra_cleaned_data;

--- Descriptive Statistics
---  1. Count of Products
SELECT COUNT(*) AS total_products
FROM myntra_cleaned_data;

--- 2. Minimum, Maximum, Average Price
SELECT 
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    AVG(price) AS avg_price
FROM myntra_cleaned_data;

--- 3. Minimum, Maximum, Average Rating
SELECT 
    MIN(rating) AS min_rating,
    MAX(rating) AS max_rating,
    AVG(rating) AS avg_rating
FROM myntra_cleaned_data;

--- Variance & Standard Deviation
--- 1. Price Variability
SELECT 
    VAR(price) AS price_variance,
    STDEV(price) AS price_std_deviation
FROM myntra_cleaned_data;

--- 2. Rating Variability
SELECT 
    VAR(rating) AS rating_variance,
    STDEV(rating) AS rating_std_deviation
FROM myntra_cleaned_data;

---  Category-wise Statistics
--- 1. Average Price by Category
SELECT 
    category,
    AVG(price) AS avg_price,
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM myntra_cleaned_data
GROUP BY category
ORDER BY avg_price DESC;

--- 2. Average Rating by Brand
SELECT 
    brandName,
    AVG(rating) AS avg_rating,
    COUNT(*) AS total_products
FROM myntra_cleaned_data
GROUP BY brandName
ORDER BY avg_rating DESC;

--- Distribution Analysis
--- 1.Rating Distribution
SELECT 
    FLOOR(rating) AS rating_group,
    COUNT(*) AS total_products
FROM myntra_cleaned_data
GROUP BY rating
ORDER BY rating_group DESC;

--- 2.Price Range Distribution
SELECT 
    CASE
        WHEN price < 500 THEN 'Below 500'
        WHEN price BETWEEN 500 AND 1000 THEN '500-1000'
        WHEN price BETWEEN 1001 AND 2000 THEN '1000-2000'
        ELSE 'Above 2000'
    END AS price_range,
    COUNT(*) AS total_products
FROM myntra_cleaned_data
GROUP BY price;

--- Correlation Analysis (Price vs Rating)
SELECT 
    (AVG(price * rating) - AVG(price) * AVG(rating)) / 
    (STDEV(price) * STDEV(rating)) AS correlation_price_rating
FROM myntra_cleaned_data;

--- Top Performing Products
--- Top 5 Rated Products
SELECT name, rating
FROM myntra_cleaned_data
ORDER BY rating DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;
