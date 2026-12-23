-- TASK 2.1: Display city along with its country name
SELECT city.name AS city_name,
country.name AS country_name FROM city
INNER JOIN country ON city.CountryCode = country.Code;

-- Task 2.2: Display each country's name along with its capital city

SELECT
    country.Name AS Country_Name,
    city.Name AS Capital_City
FROM country
INNER JOIN city
ON country.Capital = city.ID;

-- Task 2.3: Country name, city name and language spoken
SELECT
    country.Name AS Country_Name,
    city.Name AS Capital_City,
    countrylanguage.language AS Language_Spoken
FROM country
INNER JOIN city
ON country.Code = city.CountryCode
INNER JOIN countrylanguage ON country.Code = countrylanguage.CountryCode;

-- Task 2.4: Countries with no city information
SELECT country.name AS Country_Name
FROM country LEFT JOIN city
ON country.CODE = city.CountryCode
WHERE city.id is NULL;
