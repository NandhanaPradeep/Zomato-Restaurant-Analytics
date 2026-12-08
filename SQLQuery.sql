SELECT COUNT(*) AS TOTAL_RESTAURANTS FROM dbo.Zomato_Restaurants;
SELECT * FROM dbo.Zomato_Restaurants;
SELECT COLUMN_NAME,DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='Zomato_Restaurants';
SELECT COUNT(*) FROM dbo.Zomato_Restaurants WHERE name IS NULL;
SELECT
    SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS Missing_Name,
    SUM(CASE WHEN online_order IS NULL THEN 1 ELSE 0 END) AS Missing_Online_Order,
    SUM(CASE WHEN book_table IS NULL THEN 1 ELSE 0 END) AS Missing_Book_Table,
    SUM(CASE WHEN rate IS NULL THEN 1 ELSE 0 END) AS Missing_Rate,
    SUM(CASE WHEN votes IS NULL THEN 1 ELSE 0 END) AS Missing_Votes,
    SUM(CASE WHEN approx_cost_for_two_people IS NULL THEN 1 ELSE 0 END) AS Missing_Cost,
    SUM(CASE WHEN listed_in_type IS NULL THEN 1 ELSE 0 END) AS Missing_Category
FROM dbo.Zomato_Restaurants;
SELECT name,COUNT(*) AS Total from dbo.Zomato_Restaurants group by name;
SELECT name,COUNT(*) AS Total from dbo.Zomato_Restaurants group by name having count(*)>1;
SELECT name,
online_order,
book_table,
rate,
votes,
approx_cost_for_two_people,
listed_in_type,
count(*) from dbo.Zomato_Restaurants
group by name,
online_order,
    book_table,
    rate,
    votes,
    approx_cost_for_two_people,
    listed_in_type Having count(*) >1;

    SELECT DISTINCT online_order
FROM dbo.Zomato_Restaurants;

SELECT DISTINCT book_table
FROM dbo.Zomato_Restaurants;

SELECT DISTINCT listed_in_type
FROM dbo.Zomato_Restaurants;

SELECT DISTINCT rate
FROM dbo.Zomato_Restaurants
ORDER BY rate;

SELECT DISTINCT listed_in_type
FROM dbo.Zomato_Restaurants
ORDER BY listed_in_type;

SELECT DISTINCT rate
FROM dbo.Zomato_Restaurants
ORDER BY rate;

SELECT
    rate,
    CAST(REPLACE(rate, '/5', '') AS FLOAT) AS Rating_Number
FROM dbo.Zomato_Restaurants;

SELECT
    MIN(approx_cost_for_two_people) AS Minimum_Cost,
    MAX(approx_cost_for_two_people) AS Maximum_Cost,
    AVG(approx_cost_for_two_people) AS Average_Cost
FROM dbo.Zomato_Restaurants;

select * from dbo.Zomato_Cleaned;

SELECT COUNT(*) AS Total_Rows
FROM dbo.Zomato_Cleaned;


SELECT *
FROM dbo.Zomato_Cleaned;

SELECT COUNT(*) AS Total_Rows
FROM dbo.Zomato_Cleaned;

SELECT
    listed_in_type,
    COUNT(*) AS Total_Restaurants
FROM dbo.Zomato_Cleaned
GROUP BY listed_in_type
ORDER BY Total_Restaurants DESC;

SELECT
    listed_in_type,
    AVG(rating) AS Average_Rating
FROM dbo.Zomato_Cleaned
GROUP BY listed_in_type
ORDER BY Average_Rating DESC;


SELECT
    listed_in_type,
    AVG(approx_cost_for_two_people) AS Average_Cost
FROM dbo.Zomato_Cleaned
GROUP BY listed_in_type
ORDER BY Average_Cost DESC;

SELECT
    online_order,
    COUNT(*) AS Total_Restaurants
FROM dbo.Zomato_Cleaned
GROUP BY online_order
ORDER BY Total_Restaurants DESC;

SELECT
    book_table,
    COUNT(*) AS Total_Restaurants
FROM dbo.Zomato_Cleaned
GROUP BY book_table
ORDER BY Total_Restaurants DESC;


SELECT TOP 10
    name,
    rating,
    votes,
    listed_in_type
FROM dbo.Zomato_Cleaned
ORDER BY rating DESC, votes DESC;


SELECT TOP 10
    name,
    votes,
    rating,
    listed_in_type
FROM dbo.Zomato_Cleaned
ORDER BY votes DESC;

SELECT
    COUNT(*) AS Total_Restaurants,
    AVG(rating) AS Average_Rating,
    MAX(rating) AS Highest_Rating,
    MIN(rating) AS Lowest_Rating,
    SUM(votes) AS Total_Votes
FROM dbo.Zomato_Cleaned;


SELECT TOP 10
    name,
    approx_cost_for_two_people,
    rating,
    votes
FROM dbo.Zomato_Cleaned
ORDER BY approx_cost_for_two_people DESC;


SELECT
    COUNT(*) AS Highly_Rated_Restaurants
FROM dbo.Zomato_Cleaned
WHERE rating > 4;



SELECT
    listed_in_type,
    COUNT(*) AS Total_Restaurants,
    AVG(rating) AS Average_Rating,
    AVG(approx_cost_for_two_people) AS Average_Cost,
    SUM(votes) AS Total_Votes
FROM dbo.Zomato_Cleaned
GROUP BY listed_in_type
ORDER BY Total_Restaurants DESC;