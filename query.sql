/*Show the details of orders made by customers in Germany*/
SELECT 
    *
FROM
    orders
WHERE
    customerid NOT IN (SELECT 
            customerid
        FROM
            customers
        WHERE
            country = 'Germany');