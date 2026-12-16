--Find products with red coours or sizes M
--Expected o/p : product_id, productname, productcolor and productsize are in the exact same sequence.
--               The o/p should be sorted by returndate and territory_id in ascending order.
SELECT
    product_id, productname, productcolor, productsize
    FROM products
    WHERE productcolor = 'Red' AND productsize = 'M'
    ORDER BY 2 ASC;