USE geography;
-- =================================
-- PART 1 - Countries and continents
-- =================================

-- 1. View countries table.

SELECT * FROM countries;

-- 2. Finding the number of all countries.

SELECT COUNT(*) FROM countries;

-- Conclusion:
-- This database includes 250 countries.


-- 3. Finding the largest and the smallest country.

SELECT * FROM countries
ORDER BY are_in_sq_km DESC;

SELECT * FROM countries
ORDER BY are_in_sq_km;

-- Conclusion: 
-- The largest country is Russia.
-- Тhe smallest country is The Vatican.


-- 4. How many countries are in Europe?

SELECT COUNT(*) FROM countries
WHERE continent_code = 'EU';

-- Conclusion: 
-- The European continent has 53 countries, according to this databse.


-- 5. Which are the largest and smallest countries in Europe?

SELECT *
FROM countries
WHERE continent_code = 'EU'
ORDER BY are_in_sq_km DESC;

SELECT *
FROM countries
WHERE continent_code = 'EU'
ORDER BY are_in_sq_km;


-- Conclusion: 
-- The largest country in Europe is Russia.
-- The smallest country in Europe is The Vatican.


-- 6. The number of countries in each continent.

SELECT continent_code, COUNT(*) AS country_count
FROM countries
GROUP BY continent_code;

-- 7. Average population by continent.

SELECT continent_code, AVG(population) AS avg_population_by_continent
FROM countries
GROUP BY continent_code;



-- ============================
-- PART 2 - Mountains and peaks
-- ============================

-- 1. View countries table.

SELECT * FROM peaks;

-- 2. Which are the highest and lowest peaks.

SELECT MIN(elevation), MAX(elevation) FROM peaks;

-- Conclusion:
-- Shows the height of the lowest (Kom) and highest (Everest) peak in this database.


-- 3. How many mountains have peaks?

SELECT COUNT(DISTINCT mountain_id) FROM peaks;

-- Conclusion:
-- There are 22 distinct mountains in which the peaks are located, according to this database.


-- 4. What is the total number of peaks?

SELECT COUNT(*) FROM peaks;

-- Conclusion:
-- There are 48 peaks in the mountains in this database.


-- 5. Which mountains has the largest number of peaks?

SELECT p.mountain_id, m.mountain_range, COUNT(p.id) AS peak_count
FROM peaks p
JOIN mountains m ON p.mountain_id = m.id
GROUP BY p.mountain_id
ORDER BY peak_count DESC;

-- Conclusion:
-- According to the database Andes have the highest number of peaks (7).
-- Trans Mexican volcanic belt has the fewest peaks (1).


-- 6. How many mountains have more than 3 peaks?

SELECT COUNT(*) FROM
(SELECT mountain_id, COUNT(id) AS peak_count
FROM peaks 
GROUP BY mountain_id
HAVING peak_count > 3) AS mountain_count;

-- Conclusion:
-- In this database there are 5 mountains with more than 3 peaks.


-- =============================
-- PART 3 - Demographic analysis
-- =============================

-- 1. What is the population density on the continents?

SELECT continent_code,
ROUND(SUM(population), 2) / ROUND(SUM(are_in_sq_km), 2) AS population_density
FROM countries
GROUP BY continent_code
ORDER BY population_density DESC;

-- Conclusion:
-- The Asian continent is the most densely populated (131 people per square kilometer).


-- 2. Which are the 10 most densely populated countries?

SELECT country_name, population / are_in_sq_km AS density
FROM countries
ORDER BY density DESC
LIMIT 10;

-- Conclusion:
-- Monaco is the most densely populated country (Around 33 thousand people per square kilometer).


-- 3. What are the capitals of the largest countries?

SELECT country_name, capital, are_in_sq_km
FROM countries
ORDER BY are_in_sq_km DESC
LIMIT 10;

-- Conclusion:
-- The capitals ot the 9 largest countries by area include (Antarctica is excluded): 
-- Mosscow, Ottawa, Washington, Beijing, Brasilia, Canberra, New Delhi, Buenos Aires, Astana.


-- ==================================================
-- PART 4 - Mountains by country and average altitude
-- ==================================================

-- 1. Average height of peaks along mountain ranges.

SELECT mountain_range, AVG(elevation) AS avg_elevation
FROM mountains m
JOIN peaks p ON m.id = p.mountain_id
GROUP BY mountain_range
ORDER BY avg_elevation DESC;

-- Conclusion:
-- Based on the data here the mountain with the highest average height is Karakoram.


-- 2. In which countries are the mountains with the highest peaks located?

SELECT c.country_name, MAX(p.elevation) AS highest_peaks
FROM countries c
JOIN mountains_countries mc ON c.country_code = mc.country_code
JOIN mountains m ON mc.mountain_id = m.id
JOIN peaks p ON m.id = p.mountain_id
GROUP BY c.country_name
ORDER BY highest_peaks DESC
LIMIT 10;

-- Conclusion:
-- The highest peak (Everest) appears to be the border between Nepal, China and India.