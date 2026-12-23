-- Task 5.1: Stored procedure that displays countries based on a continent selected by the user
Use world

 DELIMITER $$
-- CREATE PROCEDURE GetCountriesByContinent(IN continent_name VARCHAR(50))
-- BEGIN
--     SELECT Name, Continent,Population
--     FROM country
--     WHERE Continent = continent_name;
-- END $$

DELIMITER ;

CALL GetCountriesByContinent('Asia');
CALL GetCountriesByContinent('Africa');
CALL GetCountriesByContinent('Europe');

-- Task 5.2: Stored procedure that displays the top 5 most populated cities for a selected country.

DELIMITER $$
-- CREATE PROCEDURE GetTop5Cities(IN country_name VARCHAR(50))
-- BEGIN 
--     SELECT Name, Population, CountryCode
--     FROM city
--     WHERE CountryCode = (
--         SELECT Code
--         FROM country
--         WHERE Name = country_name
--     )
--     ORDER BY Population DESC
--     LIMIT 5;
-- END $$

DELIMITER ;
Call GetTop5Cities('India');

-- Task 5.3: Stored procedure that calculates the number of official languages recorded for each country.    
DELIMITER $$
-- CREATE PROCEDURE OfficialLanguages()
-- BEGIN 
--     SELECT CountryCode,COUNT(*) AS Total_Official_Languages
--     FROM countrylanguage
--     WHERE IsOfficial ='T'
--     GROUP BY CountryCode;
--     END $$
    
DELIMITER ;

Call OfficialLanguages();

-- Task 5.4: Stored procedure that generates a population summary for a selected continent, including total countries, total population, average population,
-- highest population and lowest population
DELIMITER $$
-- DROP PROCEDURE IF EXISTS ContinentPopulationSummary;
-- CREATE PROCEDURE ContinentPopulationSummary(IN continent_name VARCHAR(50))
-- BEGIN 
--     SELECT Continent,
--     COUNT(Name) AS Total_Countries, 
--     COUNT(Population) AS Total_Population,
--     AVG(Population) AS Average_Population,
--     MAX(Population) AS Higher_Population, 
--     MIN(Population) AS Lower_Population
--     FROM country 
--     WHERE Continent = continent_name
--        GROUP BY Continent;
-- END $$

DELIMITER ;
Call ContinentPopulationSummary('Asia');
Call ContinentPopulationSummary('Africa');
Call ContinentPopulationSummary('Europe');

    

