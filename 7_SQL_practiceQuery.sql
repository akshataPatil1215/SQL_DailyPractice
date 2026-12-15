--Find the total numbers of unique products retirned across all territories
--Expeceted o/p : unique_products_retuned
SELECT
    COUNT(DISTINCT product_id) as unique_products_returned
    FROM returns;