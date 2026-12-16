--Find all customers with an anual income greater than 75000 and no children
--Expected o/p : firstname, lastname, annualincome are in the exact same sequence.
--               The o/p should be sorted by annualincome in descending order.
SELECT
    firstname, lastname, annulaincome
    FROM customers
    WHERE annualincome > 75000 AND totalchildren = 0 
    ORDER BY 3 DESC;