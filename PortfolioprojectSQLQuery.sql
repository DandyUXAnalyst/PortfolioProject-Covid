SELECT *
  FROM [Portfolio-Project].[dbo].[Covid-Vaccinations]

  SELECT *
FROM  [Portfolio-Project].[dbo].[Covid-Deaths]
 
--Getting started by selecting the data we are going to use

SELECT [continent], [location], [date], [total_cases],[new_cases],[total_deaths],[population]
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
ORDER BY
  3,4 
-- Looking at the total cases vs total deaths
-- get the percentage on the likilihood of getting covid in your country

SELECT  [location], [date], [total_cases],[total_deaths],([total_deaths]/[total_cases])*100 AS Deathpercentage
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
ORDER BY
  1,2

  -- While the first query did work since is dividing by zero is underfined. 
  -- we use the CASE statement

SELECT 
    location, date, total_cases, total_deaths,
    CASE 
        WHEN total_cases = 0 THEN 0
        ELSE (total_deaths / total_cases) * 100
    END AS DeathPercentage
FROM 
    [Portfolio-Project].[dbo].[Covid-Deaths]
WHERE location LIKE '%State%'
ORDER BY 
    1, 2;

-- looking at total_cases vs Population
-- show what number of the population got Covid

SELECT [continent], [location], [date],[population], [total_cases],([total_deaths]/[population])*100 AS CovidPercentage
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
WHERE 
[location] LIKE '%State%'
ORDER BY 
    1, 2;

-- What country have the highest covid infection rate compare with population

SELECT TOP 60 [continent], [location],[population], MAX([total_cases]) AS HighestInfectionCOUNT, MAX(([total_cases] /[population]))*100 AS CovidPercentagePopulation
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
-- WHERE [location] like '%State%'
GROUP BY
  [continent],[location],[population]
ORDER BY 
    CovidPercentagePopulation desc

--Showing countries with the highest Death count by population

SELECT TOP 15 [continent], [location], MAX(CAST([total_deaths] AS INT)) AS TotalDeathCount
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
WHERE 
  [continent] is not null
GROUP BY
  [continent],[location],[population]
ORDER BY 
    TotalDeathCount desc

--Showing [continent] with the highest Death count by population

SELECT [location], MAX(CAST([total_deaths] AS INT)) AS TotalDeathCount
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
WHERE 
  [continent] is null
GROUP BY
  [location]
ORDER BY 
    TotalDeathCount desc

-- Break down by Global numbers
SELECT [date], SUM([new_cases]) AS Total_cases, SUM(CAST([new_deaths] AS INT)) AS Total_deaths, 
SUM(CAST([new_deaths] AS INT))/SUM([new_cases])*100 AS Deathpercentage
FROM
  [Portfolio-Project].[dbo].[Covid-Deaths]
GROUP BY
  [date]
ORDER BY 
    1,2




SELECT TOP 15*
  FROM [Portfolio-Project].[dbo].[Covid-Deaths] Dea
join
  [Portfolio-Project].[dbo].[Covid-Vaccinations] Vac
on
  [Dea].location = Vac.location
  AND
  Dea.date = Vac.date

  --Looking at Total_population vs Total_Vaccinated
  SELECT TOP 15 Dea.continent,Dea.location,Dea.date,Dea.population,Dea.new_vaccinations
  FROM [Portfolio-Project].[dbo].[Covid-Deaths] Dea
join
  [Portfolio-Project].[dbo].[Covid-Vaccinations] Vac
on
  [Dea].location = Vac.location
  AND
  Dea.date = Vac.date
WHERE dea.continent is not NULL
ORDER BY
  1,2,3

  SELECT *
  FROM [Portfolio-Project].[dbo].[Covid-Vaccinations]

  SELECT *
FROM  [Portfolio-Project].[dbo].[Covid-Deaths]
 
--Getting started by selecting the data we are going to use

SELECT [continent], [location], [date], [total_cases],[new_cases],[total_deaths],[population]
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
ORDER BY
  3,4 
-- Looking at the total cases vs total deaths
-- get the percentage on the likilihood of getting covid in your country

SELECT  [location], [date], [total_cases],[total_deaths],([total_deaths]/[total_cases])*100 AS Deathpercentage
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
ORDER BY
  1,2

  -- While the first query did work since is dividing by zero is underfined. 
  -- we use the CASE statement

SELECT 
    location, date, total_cases, total_deaths,
    CASE 
        WHEN total_cases = 0 THEN 0
        ELSE (total_deaths / total_cases) * 100
    END AS DeathPercentage
FROM 
    [Portfolio-Project].[dbo].[Covid-Deaths]
WHERE location LIKE '%State%'
ORDER BY 
    1, 2;

-- looking at total_cases vs Population
-- show what number of the population got Covid

SELECT [continent], [location], [date],[population], [total_cases],([total_deaths]/[population])*100 AS CovidPercentage
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
WHERE 
[location] LIKE '%State%'
ORDER BY 
    1, 2;

-- What country have the highest covid infection rate compare with population

SELECT TOP 60 [continent], [location],[population], MAX([total_cases]) AS HighestInfectionCOUNT, MAX(([total_cases] /[population]))*100 AS CovidPercentagePopulation
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
-- WHERE [location] like '%State%'
GROUP BY
  [continent],[location],[population]
ORDER BY 
    CovidPercentagePopulation desc

--Showing countries with the highest Death count by population

SELECT TOP 15 [continent], [location], MAX(CAST([total_deaths] AS INT)) AS TotalDeathCount
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
WHERE 
  [continent] is not null
GROUP BY
  [continent],[location],[population]
ORDER BY 
    TotalDeathCount desc

--Showing [continent] with the highest Death count by population

SELECT [location], MAX(CAST([total_deaths] AS INT)) AS TotalDeathCount
FROM   
  [Portfolio-Project].[dbo].[Covid-Deaths]
WHERE 
  [continent] is null
GROUP BY
  [location]
ORDER BY 
    TotalDeathCount desc

-- Break down by Global numbers
SELECT [date], SUM([new_cases]) AS Total_cases, SUM(CAST([new_deaths] AS INT)) AS Total_deaths, 
SUM(CAST([new_deaths] AS INT))/SUM([new_cases])*100 AS Deathpercentage
FROM
  [Portfolio-Project].[dbo].[Covid-Deaths]
GROUP BY
  [date]
ORDER BY 
    1,2




SELECT TOP 15*
  FROM [Portfolio-Project].[dbo].[Covid-Deaths] Dea
join
  [Portfolio-Project].[dbo].[Covid-Vaccinations] Vac
on
  [Dea].location = Vac.location
  AND
  Dea.date = Vac.date

  --To get the sum of all location 
  SELECT TOP 10 Dea.continent,Dea.location,Dea.date,Dea.population,Dea.new_vaccinations,
  SUM(CAST(Dea.new_vaccinations AS bigint)) OVER(PARTITION BY [Dea].location ORDER BY [Dea].location, Dea.date)
  FROM 
    [Portfolio-Project].[dbo].[Covid-Deaths] Dea
join
  [Portfolio-Project].[dbo].[Covid-Vaccinations] Vac
on
  [Dea].location = Vac.location
  AND
  Dea.date = Vac.date
WHERE 
  Dea.[continent] is not null
ORDER BY
  1,2,3

SELECT Dea.continent,Dea.location,Dea.date,Dea.population,Dea.new_vaccinations,
  SUM(CONVERT(bigint,Dea.new_vaccinations)) OVER(PARTITION BY [Dea].location ORDER BY [Dea].location, Dea.date) as RollingPeopleVaccinated
  FROM 
    [Portfolio-Project].[dbo].[Covid-Deaths] Dea 
join
  [Portfolio-Project].[dbo].[Covid-Vaccinations] Vac
on
  [Dea].location = Vac.location
  AND
  Dea.date = Vac.date
WHERE 
  Dea.[continent] is not null
ORDER BY
  2,3

--Using a CTE to know how many people are vaccinated in a country

With PopvsVac AS (
  SELECT
        Dea.continent,
        Dea.location,
        Dea.date,
        Dea.population,
        Dea.new_vaccinations,
  SUM(CONVERT(bigint,Dea.new_vaccinations)) OVER(PARTITION BY [Dea].location ORDER BY [Dea].location, Dea.date) as RollingPeopleVaccinated
  FROM 
    [Portfolio-Project].[dbo].[Covid-Deaths] Dea 
join
  [Portfolio-Project].[dbo].[Covid-Vaccinations] Vac
on
  [Dea].location = Vac.location
  AND
  Dea.date = Vac.date
WHERE 
  Dea.[continent] is not null
 )
 SELECT *
FROM PopvsVac;

 --Using a CTE to know how many people are vaccinated in a country
WITH PopvsVac AS
(
    SELECT 
        Dea.continent,
        Dea.location,
        Dea.date,
        Dea.population,
        Dea.new_vaccinations,
        SUM(CONVERT(bigint, Dea.new_vaccinations)) 
            OVER(PARTITION BY Dea.location ORDER BY Dea.location, Dea.date) 
            AS RollingPeopleVaccinated
    FROM [Portfolio-Project].[dbo].[Covid-Deaths] Dea
    JOIN [Portfolio-Project].[dbo].[Covid-Vaccinations] Vac
        ON Dea.location = Vac.location
        AND Dea.date = Vac.date
    WHERE Dea.[continent] IS NOT NULL
)
SELECT *, (RollingPeopleVaccinated/population)*100
FROM PopvsVac;

create view PercentPopulationVaccinated as 
SELECT [date], SUM([new_cases]) AS Total_cases, SUM(CAST([new_deaths] AS INT)) AS Total_deaths, 
SUM(CAST([new_deaths] AS INT))/SUM([new_cases])*100 AS Deathpercentage
FROM
  [Portfolio-Project].[dbo].[Covid-Deaths]
GROUP BY
  [date]
--ORDER BY 1,2
