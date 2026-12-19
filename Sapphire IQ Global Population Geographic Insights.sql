USE world;

-- =====================================
-- SAPPHIRE IQ SQL PROJECT
-- =====================================

-- OBJECTIVE 1: Explore Country and City Information

-- TASK 1.1: Display all countries
SELECT * FROM country;

-- TASK 1.2: First 10 countries with population

SELECT Name, Population
FROM country
ORDER BY Name
LIMIT 10; 

-- TASK 1.3: Countries in Asia, Europe and Africa

SELECT Name, Continent, Population
FROM country
WHERE Continent IN ('Asia', 'Europe', 'Africa')
ORDER BY Continent, Name;

-- OBJECTIVE 2: Connect Information from Multiple Tables

-- TASK 2.1: Each city with corresponding country name

SELECT
    city.Name AS City_Name,
    country.Name AS Country_Name,
    city.Population
FROM city
INNER JOIN country
    ON city.CountryCode = country.Code
ORDER BY country.Name, city.Name;

-- TASK 2.2: Country name with capital city

SELECT
    country.Name AS Country_Name,
    city.Name AS Capital_City
FROM country
LEFT JOIN city
    ON country.Capital = city.ID
ORDER BY country.Name;

-- TASK 2.3: Country, City and Language Report

SELECT
    country.Name AS Country_Name,
    city.Name AS City_Name,
    countrylanguage.Language
FROM country
INNER JOIN city
    ON country.Code = city.CountryCode
INNER JOIN countrylanguage
    ON country.Code = countrylanguage.CountryCode
ORDER BY country.Name, city.Name, countrylanguage.Language;

-- TASK 2.4: Countries with no city information

SELECT
    country.Name AS Country_Name
FROM country
LEFT JOIN city
    ON country.Code = city.CountryCode
WHERE city.ID IS NULL
ORDER BY country.Name;

-- TASK 3.1: Number of countries per continent

SELECT
    Continent,
    COUNT(*) AS Total_Countries
FROM country
GROUP BY Continent
ORDER BY Total_Countries DESC;

-- TASK 3.2: Total population per continent

SELECT
    Continent,
    SUM(Population) AS Total_Population
FROM country
GROUP BY Continent
ORDER BY Total_Population DESC;

-- TASK 3.3: Average country population per continent

SELECT
    Continent,
    ROUND(AVG(Population), 2) AS Average_Population
FROM country
GROUP BY Continent
ORDER BY Average_Population DESC;

-- TASK 3.4 – Continents with Total Population Above 500 Million

SELECT
    Continent,
    SUM(Population) AS Total_Population
FROM country
GROUP BY Continent
HAVING SUM(Population) > 500000000
ORDER BY Total_Population DESC;

-- TASK 4.1  – Countries with Population Above 100 Million

SELECT
    Name AS Country_Name,
    Continent,
    Population
FROM country
WHERE Population > 100000000
ORDER BY Population DESC;

-- Task 4.2 – Top 5 Most Populated Countries Within Each Continent

SELECT
    Continent,
    Country_Name,
    Population,
    Country_Rank
FROM (
    SELECT
        Continent,
        Name AS Country_Name,
        Population,
        ROW_NUMBER() OVER (
            PARTITION BY Continent
            ORDER BY Population DESC
        ) AS Country_Rank
    FROM country
) AS Ranked_Countries
WHERE Country_Rank <= 5
ORDER BY Continent, Country_Rank;

-- Task 4.3 – Percentage Contribution of Each Country to Continent Population

SELECT
    Name AS Country_Name,
    Continent,
    Population,
    ROUND(
        Population * 100.0 /
        SUM(Population) OVER (PARTITION BY Continent),
        2
    ) AS Population_Percentage
FROM country
ORDER BY Continent, Population_Percentage DESC;

-- Task 4.4 – Countries with Population Above Average Population of Their Continent

SELECT
    Name AS Country_Name,
    Continent,
    Population,
    ROUND(Continent_Average, 2) AS Average_Continent_Population
FROM (
    SELECT
        Name,
        Continent,
        Population,
        AVG(Population) OVER (
            PARTITION BY Continent
        ) AS Continent_Average
    FROM country
) AS Country_Averages
WHERE Population > Continent_Average
ORDER BY Continent, Population DESC;

-- Task 5.1 – Procedure to List Countries for a Selected Continent

DROP PROCEDURE IF EXISTS GetCountriesByContinent;

DELIMITER $$

CREATE PROCEDURE GetCountriesByContinent(
    IN p_continent VARCHAR(50)
)
BEGIN
    SELECT
        Name AS Country_Name,
        Continent,
        Population
    FROM country
    WHERE Continent = p_continent
    ORDER BY Population DESC;
END $$

DELIMITER ;

-- Execute the procedure
CALL GetCountriesByContinent('Asia');

-- Task 5.2 – Procedure to List Top 5 Populated Cities for a Selected Country

DROP PROCEDURE IF EXISTS GetTop5CitiesByCountry;

DELIMITER $$

CREATE PROCEDURE GetTop5CitiesByCountry(
    IN p_country_name VARCHAR(100)
)
BEGIN
    SELECT
        country.Name AS Country_Name,
        city.Name AS City_Name,
        city.Population
    FROM city
    INNER JOIN country
        ON city.CountryCode = country.Code
    WHERE country.Name = p_country_name
    ORDER BY city.Population DESC
    LIMIT 5;
END $$

DELIMITER ;

-- Execute the procedure
CALL GetTop5CitiesByCountry('India');

-- Task 5.3 – Procedure to Count Official Languages per Country

DROP PROCEDURE IF EXISTS CountOfficialLanguages;

DELIMITER $$

CREATE PROCEDURE CountOfficialLanguages()
BEGIN
    SELECT
        country.Name AS Country_Name,
        COUNT(
            DISTINCT CASE
                WHEN countrylanguage.IsOfficial = 'T'
                THEN countrylanguage.Language
            END
        ) AS Official_Language_Count
    FROM country
    LEFT JOIN countrylanguage
        ON country.Code = countrylanguage.CountryCode
    GROUP BY country.Code, country.Name
    ORDER BY country.Name;
END $$

DELIMITER ;

-- Execute the procedure
CALL CountOfficialLanguages();

-- Task 5.4 – Population Summary for a Selected Continent

DROP PROCEDURE IF EXISTS GetContinentPopulationSummary;

DELIMITER $$

CREATE PROCEDURE GetContinentPopulationSummary(
    IN p_continent VARCHAR(50)
)
BEGIN
    SELECT
        Continent,
        COUNT(*) AS Total_Countries,
        SUM(Population) AS Total_Population,
        ROUND(AVG(Population), 2) AS Average_Population,
        MAX(Population) AS Maximum_Population,
        MIN(Population) AS Minimum_Population
    FROM country
    WHERE Continent = p_continent
    GROUP BY Continent;
END $$

DELIMITER ;

-- Execute the procedure
CALL GetContinentPopulationSummary('Asia');

-- Task 6.1 – Create Audit Table for City Population Changes

CREATE TABLE IF NOT EXISTS city_population_audit (
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    City_ID INT NOT NULL,
    City_Name VARCHAR(100),
    Old_Population INT,
    New_Population INT,
    Changed_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Task 6.2 – Create Trigger to Record Old and New City Population

DROP TRIGGER IF EXISTS trg_city_population_update;

DELIMITER $$

CREATE TRIGGER trg_city_population_update
AFTER UPDATE ON city
FOR EACH ROW
BEGIN
    IF OLD.Population <> NEW.Population THEN
        INSERT INTO city_population_audit (
            City_ID,
            City_Name,
            Old_Population,
            New_Population
        )
        VALUES (
            OLD.ID,
            NEW.Name,
            OLD.Population,
            NEW.Population
        );
    END IF;
END $$

DELIMITER ;

-- Task 6.3 – Update a City's Population and Verify the Audit Entry

-- Check the city before updating
SELECT ID, Name, Population
FROM city
WHERE ID = 1;

-- Increase the selected city's population by 1000
UPDATE city
SET Population = Population + 1000
WHERE ID = 1;

-- Verify the updated population
SELECT ID, Name, Population
FROM city
WHERE ID = 1;

-- Verify the audit entry
SELECT *
FROM city_population_audit
WHERE City_ID = 1
ORDER BY Audit_ID DESC;

-- Task 6.4 – Report Complete City Population Change History

SELECT
    Audit_ID,
    City_ID,
    City_Name,
    Old_Population,
    New_Population,
    Changed_At
FROM city_population_audit
ORDER BY Changed_At DESC, Audit_ID DESC;
