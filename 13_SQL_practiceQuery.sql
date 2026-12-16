--Find the customer with maritial status 'M' and with total children greater than 2.
--Expected o/p : firstname, lastname and totalchildren are in the exact same sequence.
--               The o/p should be sorted by firstname and last name in ascending order.
SELECT
    firstname, lastname, totalchildren
    FROM customers
    WHERE maritalstatus = 'M' AND totalchildren > 2
    ORDER BY 1 ASC, 2 ASC;