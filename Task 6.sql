Use world;

-- Task 6.1: Separate audit table to store city population changes
-- CREATE TABLE city_population_audit(
-- audit_id INT AUTO_INCREMENT PRIMARY KEY,
-- city_id INT,
-- city_name VARCHAR(100),
-- old_population INT,
-- new_population INT,
-- change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );
DESCRIBE city_population_audit;

-- Task 6.2: Trigger that automatically records the old and new population whenever a city's population is updated
DROP TRIGGER IF EXISTS city_population_update;

DELIMITER //
-- CREATE TRIGGER city_population_update
-- AFTER UPDATE ON city
-- FOR EACH ROW
-- BEGIN
--     IF OLD.Population <> NEW.Population THEN

--         INSERT INTO city_population_audit
--         (city_id, old_population, new_population, change_date)

--         VALUES
--         (OLD.ID, OLD.Population, NEW.Population, NOW());

--     END IF;
-- END //
DELIMITER ;
SHOW TRIGGERS FROM world;

-- Task 6.3: Update the population of a city and verify whether the trigger has stored the changes in the audit table.
SELECT ID, Name, Population
FROM city
WHERE ID = 5;
USE world;

SELECT ID, Name, Population
FROM city
WHERE ID = 5;

UPDATE city
SET Population = 14000000
WHERE ID = 5;
SELECT * FROM city_population_audit;

-- Task 6.4: Generate a report displaying the complete history of city population changes
SELECT
    c.Name AS City_Name,
    a.old_population AS Old_Population,
    a.new_population AS New_Population,
    a.change_date AS Change_Date
FROM city_population_audit a
INNER JOIN city c
ON a.city_id = c.ID
ORDER BY a.change_date DESC;