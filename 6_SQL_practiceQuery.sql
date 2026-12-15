--Count of customers in each eductionlevel.
--Expected o/p : eductionlevel and customer_count are in the exact same sequence.
---              o/p should be sorted in ascending order.
SELECT 
    eductionlevel, COUNT(eductionlevel) as customer_count
    FROM customers
    GROUP BY 1
    ORDER BY 1
