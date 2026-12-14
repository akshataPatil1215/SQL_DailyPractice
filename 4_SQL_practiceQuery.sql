--Select the unique territories from the TERRITORY table.
--Expected output: Unique territories with their respective region, country, and continent
--                 are in the exact same sequence. The output should be sorted by region and country in ascending order.

SELECT DISTINCT salesterritory_id, region, country, continent
FROM territory
ORDER BY region ASC, country ASC;