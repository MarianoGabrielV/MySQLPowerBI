SHOW DATABASES;
USE world;
SELECT DATABASE();


## Vista de Paises 
CREATE OR REPLACE VIEW v_countries AS
SELECT
  Code AS country_code,
  Name AS country,
  Continent,
  Region,
  SurfaceArea,
  Population,
  LifeExpectancy,
  GNP,
  Capital
FROM country;

## Chequeo
SELECT * FROM v_countries LIMIT 10;

## Vista de ciudades con pais y continente
CREATE OR REPLACE VIEW v_cities AS
SELECT
  ci.ID AS city_id,
  ci.Name AS city,
  ci.District,
  ci.Population AS city_population,
  co.Code AS country_code,
  co.Name AS country,
  co.Continent,
  co.Region
FROM city ci
JOIN country co
  ON ci.CountryCode = co.Code;

## Chequeo
SELECT * FROM v_cities ORDER BY city_population DESC LIMIT 10;

## Urbanizacion por Pais
CREATE OR REPLACE VIEW v_urbanization AS
SELECT
  co.Code AS country_code,
  co.Name AS country,
  co.Continent,
  co.Region,
  co.Population AS country_population,
  SUM(ci.Population) AS cities_population,
  ROUND(
    SUM(ci.Population) / NULLIF(co.Population, 0) * 100,
    2
  ) AS urbanization_pct
FROM country co
JOIN city ci
  ON ci.CountryCode = co.Code
GROUP BY
  co.Code, co.Name, co.Continent, co.Region, co.Population;
  
## Chequeo
SELECT *
FROM v_urbanization
ORDER BY urbanization_pct DESC
LIMIT 10;

## Vista de Idiomas
CREATE OR REPLACE VIEW v_languages AS
SELECT
  Language,
  COUNT(DISTINCT CountryCode) AS countries_count,
  SUM(CASE WHEN IsOfficial = 'T' THEN 1 ELSE 0 END) AS official_count
FROM countrylanguage
GROUP BY Language;

## Chequeo
SELECT * FROM v_languages ORDER BY countries_count DESC LIMIT 15;

## Ver todas las Views que creamos
SHOW FULL TABLES WHERE Table_type = 'VIEW';

## Poblacion total por Continente
SELECT Continent, SUM(Population) AS total_population
FROM v_countries
GROUP BY Continent

## Top ciudades 
SELECT city, country, Continent, city_population
FROM v_cities
ORDER BY city_population DESC
LIMIT 10;

SHOW FULL TABLES WHERE Table_type = 'VIEW';









