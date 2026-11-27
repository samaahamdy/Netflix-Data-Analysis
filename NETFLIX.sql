CREATE DATABASE NetflixDB;
GO
USE NetflixDB;
GO

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT show_id) AS Unique_Titles,
    SUM(CASE WHEN director IS NULL THEN 1 ELSE 0 END) AS Missing_Directors,
    SUM(CASE WHEN cast IS NULL THEN 1 ELSE 0 END) AS Missing_Cast,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS Missing_Countries,
    SUM(CASE WHEN date_added IS NULL THEN 1 ELSE 0 END) AS Missing_Dates
FROM dbo.Netflix_Cleaned_Import_FIXED;

SELECT
    type,
    COUNT(*) AS Total_Titles,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER()
        AS DECIMAL(5,2)
    ) AS Percentage
FROM dbo.Netflix_Cleaned_Import_FIXED
GROUP BY type
ORDER BY Total_Titles DESC;

SELECT
    YEAR(TRY_CONVERT(DATE, date_added)) AS Added_Year,
    COUNT(*) AS Total_Titles
FROM dbo.Netflix_Cleaned_Import_FIXED
WHERE TRY_CONVERT(DATE, date_added) IS NOT NULL
GROUP BY YEAR(TRY_CONVERT(DATE, date_added))
ORDER BY Added_Year;

SELECT TOP 10
    LTRIM(RTRIM(value)) AS Country,
    COUNT(*) AS Total_Titles
FROM dbo.Netflix_Cleaned_Import_FIXED
CROSS APPLY STRING_SPLIT(country, ',')
WHERE country IS NOT NULL
GROUP BY LTRIM(RTRIM(value))
ORDER BY Total_Titles DESC;

SELECT TOP 10
    LTRIM(RTRIM(value)) AS Genre,
    COUNT(*) AS Total_Titles
FROM dbo.Netflix_Cleaned_Import_FIXED
CROSS APPLY STRING_SPLIT(listed_in, ',')
GROUP BY LTRIM(RTRIM(value))
ORDER BY Total_Titles DESC;


SELECT
    rating,
    COUNT(*) AS Total_Titles
FROM dbo.Netflix_Cleaned_Import_FIXED
WHERE rating IS NOT NULL
  AND rating NOT LIKE '%min%'
GROUP BY rating
ORDER BY Total_Titles DESC;

SELECT
    AVG(TRY_CONVERT(
        INT,
        LEFT(duration, CHARINDEX(' ', duration + ' ') - 1)
    )) AS Avg_Movie_Duration,
    MIN(TRY_CONVERT(
        INT,
        LEFT(duration, CHARINDEX(' ', duration + ' ') - 1)
    )) AS Min_Duration,
    MAX(TRY_CONVERT(
        INT,
        LEFT(duration, CHARINDEX(' ', duration + ' ') - 1)
    )) AS Max_Duration
FROM dbo.Netflix_Cleaned_Import_FIXED
WHERE type = 'Movie';


SELECT TOP 10
    release_year,
    COUNT(*) AS Total_Titles
FROM dbo.Netflix_Cleaned_Import_FIXED
GROUP BY release_year
ORDER BY Total_Titles DESC;

