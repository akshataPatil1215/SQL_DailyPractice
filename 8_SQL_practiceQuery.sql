--Find the numer of distinct customers categoriesed by gender
--Expected o/p: gender and customer_by_gender are in the exact same sequence.
--              The o/p should be sorted by customers_by_gender in Descending order.
SELECT 
    genderr, COUNT(DISTINCT customer_id) as customers_by_gender
    FROM customers
    GROUP BY 1
    ORDER BY 2 DESC;