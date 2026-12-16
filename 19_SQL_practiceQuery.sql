--List all subcategories whre the name ends with 'kes'
--Expected o/p : subcategoryname
--               The o/p should be sorted in ascending order.
SELECT
    subcategoryname
    FROM subcategories
    WHERE subcategoryname LIKE (%kes)
    ORDER BY 1 ASC; 