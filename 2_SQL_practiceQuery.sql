--Find the names and email addresses of customers born after 1979.
--•	Expected Output: The first name, last name, and email address in the exact same sequence, sorted by first name and last name in ascending order.

SELECT firstname, lastname, emailaddress
FROM customers
WHERE birthdate > '1979-12-31'
ORDER BY firstname ASC, lastname ASC;
