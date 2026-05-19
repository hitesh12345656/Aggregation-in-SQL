-- Assignment Name: Aggregation in SQL
-- Name : Hitesh Dhoke

USE world;


-- Question 1 : Count how many cities are there in each country?
ANS:
SELECT COUNT(Country_name) AS cities FROM country;
_________________________________________________________________________________________________________________________________________________
-- Question 2 : Display all continents having more than 30 countries.
ANS:

SELECT Continent
FROM country
GROUP BY Continent
HAVING COUNT(*) > 30;
____________________________________________________________________________________________________________________________________________________
-- Question 3 : List regions whose total population exceeds 200 million.
ANS:

SELECT Region,SUM(Population)
FROM country
GROUP BY Region
HAVING SUM(Population) > 200000000;
_______________________________________________________________________________________________________________________________________________________
-- Question 4 : Find the top 5 continents by average GNP per country.
ANS:

SELECT Continent,AVG(GNP) AS average_GNP
FROM country
GROUP BY Continent 
ORDER BY average_GNP DESC
LIMIT 5;
______________________________________________________________________________________________________________________________________________________
-- Question 5 : Find the total number of official languages spoken in each continent.
ANS:

SELECT c.Continent,COUNT(cl.Language) official_language 
FROM country c
JOIN countrylanguage cl 
ON c.CountryCode = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY c.Continent;
______________________________________________________________________________________________________________________________________________________
-- Question 6 : Find the maximum and minimum GNP for each continent.
ANS:

SELECT Continent,MAX(GNP),MIN(GNP)
FROM country
GROUP BY Continent;
_____________________________________________________________________________________________________________________________________________________
Question 7 : Find the country with the highest average city population.
ANS:

SELECT country.Country_name,AVG(city.Population) AverageCityPopulation
FROM country 
JOIN city 
ON country.CountryCode = city.COuntryCode
GROUP BY country.Country_name
ORDER BY AverageCityPopulation DESC
LIMIT 1;
___________________________________________________________________________________________________________________________________________________
-- Question 8 : List continents where the average city population is greater than 200,000.
ANS:

SELECT country.Continent
FROM country
JOIN city 
ON country.CountryCode = city.CountryCode
GROUP BY country.Continent
HAVING AVG(city.Population) > 200000;
______________________________________________________________________________________________________________________________________
--Question 9 : Find the total population and average life expectancy for each continent, ordered by average life
expectancy descending.
ANS: 

SELECT Continent,SUM(Population) Total_Population,AVG(LifeExpectancy) AverageLifeExpectancy
FROM country
GROUP BY Continent
ORDER BY AverageLifeExpectancy DESC;
______________________________________________________________________________________________________________________________________________________
--Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where
the total population is over 200 million.
ANS:
Select * from country;
select * from city;

SELECT Continent,AVG(LifeExpectancy) AS highest 
FROM country
GROUP BY Continent
HAVING SUM(Population) > 2000000
ORDER BY highest DESC
LIMIT 3;

                        *END*






































