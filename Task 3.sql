-- Task 3.1: Total no. of countries in each continent
SELECT Continent, COUNT(*) AS Total_Countries
FROM country GROUP BY Continent;

-- Task 3.2: Total population of each continent.
SELECT Continent, SUM(Population) AS Total_Population
FROM country GROUP BY Continent;

-- Task 3.3: Average country population for each continent.
SELECT Continent, AVG(Population) AS Average_Population
FROM country GROUP BY Continent;

-- Task 3.4: Continents having a total population greater than 500 million.
SELECT Continent, SUM(Population) AS Total_Population
FROM country GROUP BY Continent
HAVING SUM(Population) > 500000000;
