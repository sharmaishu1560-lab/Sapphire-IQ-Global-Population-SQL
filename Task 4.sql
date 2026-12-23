USE world;
-- Task 4.1: Countries having a population greater than 100 million.
SELECT Name, Population 
FROM country 
WHERE Population > 100000000;

-- Task 4.2: Top 5 most populated countries within each continent.
SELECT Continent, Name, Population
FROM (
    SELECT
        Continent,Name,Population,
        ROW_NUMBER() OVER (
            PARTITION BY Continent
            ORDER BY Population DESC
        ) AS ranking
    FROM country
) AS ranked_countries
WHERE ranking <= 5
ORDER BY Continent, ranking;

-- Task 4.3: Percentage contribution of each country's population to its continent's total population
USE world;

-- Task 4.3: Percentage contribution of each country's population to its continent's total population

SELECT
    Continent,
    Name,
    Population,
    SUM(Population) OVER (PARTITION BY Continent) AS Continent_Total_Population,
    ROUND(
        Population * 100.0 /
        SUM(Population) OVER (PARTITION BY Continent),
        2
    ) AS Population_Percentage
FROM country
ORDER BY Continent, Population_Percentage DESC;

USE world;

-- Task 4.4: Countries having population greater than their continent's average population
SELECT
    Continent,
    Name,
    Population
FROM country AS c
WHERE Population > (
    SELECT AVG(Population)
    FROM country
    WHERE Continent = c.Continent
)
ORDER BY Continent, Population DESC;