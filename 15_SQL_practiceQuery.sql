--Find all returns between the range 2020-04-01  and 2020-06-04.
--Expected o/p : returndate, territory_id, product_id and returnquantity are in the exact same sequence.
--               The o/p should be sorted by returndate and territory_id in ascending order.
SELECT
    returndate, territory_id, product_id, returnquantity
    FROM returns
    WHERE returndate = '2020-04-01' AND '2020-06-04'
    ORDER BY 1 ASC, 4 ASC;