--Find the customers with last name 'JOHNSON' and who all are homeowner 'Y'
--Expected o/p : customer_id, firstname, lastname and homeowner are in the exact same sequence.
--               The o/p should be sorted by customer_id in ascending order.
SELECT
    customer_id, firstname, lastname, homeowner
    FROM customers
    WHERE lastname = 'JOHNSON' AND homeowner = 'Y'
    ORDER BY 1 ASC;
