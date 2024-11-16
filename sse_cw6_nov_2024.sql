-- Q1 returns (country,capital,population)
SELECT country.name AS country, country.capital, country.population
FROM country
WHERE country.population > 100000000
ORDER BY country.population DESC
;

-- Q2 returns (continent,country)
SELECT encompasses.continent, country.name AS country
FROM encompasses
JOIN country
ON encompasses.country = country.code
ORDER BY encompasses.continent, country.name
;

-- Q3 returns (organization_name,country_name))
SELECT organization.name AS organization_name, country.name AS country_name
FROM is_member
JOIN country 
ON is_member.country = country.code
JOIN organization
ON is_member.organization = organization.abbreviation
WHERE type ='member'
ORDER BY organization.name, country.name   
;

-- Q4 returns (country,neighbour,length)
SELECT c1.name AS country, c2.name AS neighbour, borders.length AS length
FROM borders
JOIN country AS c1 ON borders.country1 = c1.code or borders.country2 = c1.code
JOIN country AS c2 ON borders.country1 = c2.code or borders.country2 = c2.code
WHERE c1.code <> c2.code 
ORDER BY country, length DESC, neighbour
;

-- Q5 returns (name,type)
SELECT name, 'Country' AS type
FROM country
UNION
SELECT name, 'Province' AS type
FROM province
UNION
SELECT name, 'City' AS type
FROM city
ORDER BY name, type
;

-- Q6 returns (country,population)
SELECT name AS country, population
FROM country
WHERE country.code NOT IN
      (SELECT borders.country1
      FROM borders
      UNION
      SELECT borders.country2
      FROM borders)
ORDER BY population DESC, country
;

-- Q7 returns (country,no_neighbours,border_length)
SELECT country.name AS country, COUNT(landBorder.country) AS no_neighbours, SUM(landBorder.length) AS border_length
FROM
	(SELECT country1 AS country, country2 AS neighbour, length
 	FROM borders
	UNION ALL
	SELECT country2 AS country, country1 AS neighbour, length
	FROM borders) AS landBorder
JOIN country ON landBorder.country = country.code
GROUP BY country.name
ORDER BY country.name
;

-- Q8 returns (organization,no_members,population)
SELECT organization.name AS organization, COUNT(is_member.country) AS no_members, SUM(country.population) AS population
FROM organization
JOIN is_member ON organization.abbreviation = is_member.organization
JOIN country ON is_member.country = country.code
WHERE is_member.type = 'member'
GROUP BY organization.name
HAVING COUNT(is_member.country) >= 20
ORDER BY organization.name
;
