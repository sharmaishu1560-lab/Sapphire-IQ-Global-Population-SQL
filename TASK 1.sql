USE world;

-- Task 1.1  SELECT * FROM country
-- Task 1.2: First 10 countries along with their population.
SELECT name, population FROM country
LIMIT 10;
-- Task 1.3: Countries located in Asia, Europe and Africa.
SELECT name, continent FROM country
WHERE continent IN('Asia', 'Africa','Europe');
-- Task 1.4: Cities having a population greater than 5 million 
SELECT * FROM city
WHERE population> '5000000' 
order by population DESC