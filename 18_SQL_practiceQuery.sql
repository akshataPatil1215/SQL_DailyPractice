--Retrive all customers who have occupation 'Professional', 'Skilled Manual' and 'Clerical'
--Expected o/p : customer_id, firstname, lastname and occupation are in the exact same sequence.
--               The o/p should be sorted by firstname and lastname in ascending order.
SELECT
    customer_id, firstname, lastname, occupation
    FROM products
    WHERE occupation in ('Professional', 'Skilled Manual','Clerical')
    ORDER BY 2 ASC, 3 ASC;