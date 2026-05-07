SELECT 
    c.title,
    c.price,
    c.price - (
        SELECT AVG(price)
        FROM courses
    ) AS price_difference
FROM courses AS c;