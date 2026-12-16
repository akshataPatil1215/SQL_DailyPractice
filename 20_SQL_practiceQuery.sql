--Find all the list of customers in order of thier annual income.
--Expected o/p : customer_id, annualincome, firstname and lastname are in the exact same sequence.
--               The annualincome(highest to lowest), with a secondary sort by last name in ascending order.
SELECT
    customer_id, annualincome, firstname, lastname
    FROM customers
    ORDER BY 2 DESC, 3 ASC; 