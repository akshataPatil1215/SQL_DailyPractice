--Find firstname, lastname and gender of customers who are married and have more than 3 children
--Expected o/p : firstname, lastname and gender are in the exact same sequence.
--              The o/p should be sorted by firstname and lastname in ascending order.
SELECT
    firstname, lastname, gender
    FROM maritalstatus = 'M' and totalchildren > 3
    ORDER BY 1 ASC, 2 ASC; 