--Identity all orders placed after '2020-02-01'
--Expected o/p: ordernumber, order date are in the same sequence.
--             The o/p should be sorted by order date and ordernumber by ascending order

SELECT
    ordernumber, orderdate
    FROM sales
    WHERE orderdate > '2020-02-01'
    ORDER BY 1 ASC, 2 ASC;