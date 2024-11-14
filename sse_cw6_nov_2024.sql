-- Q1 returns (country,capital,population)
SELECT country.name, country.capital, country.population
FROM country
WHERE country.population > 100000000
ORDER BY country.population DESC
;

-- Q2 returns (continent,country)
SELECT encompasses.continent, country.name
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

;

-- Q5 returns (name,type)

;

-- Q6 returns (country,population)

;

-- Q7 returns (country,no_neighbours,border_length)

;

-- Q8 returns (organization,no_members,population)

;
