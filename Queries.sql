-- 1. Kontrollera tabeller
SELECT * FROM suppliers;
SELECT * FROM ingredients;
SELECT * FROM products;
SELECT * FROM recipes;
SELECT * FROM recipeitems;

SELECT 
    s.name AS supplier,
    s.contactperson || ' (' || s.phone || ')' AS contact_info,
    i.itemnumber,
    i.name AS ingredient,
    i.price_per_kg
FROM suppliers AS s INNER JOIN ingredients AS i
    ON s.id = i.supplier_id
ORDER BY s.name;

SELECT 
    p.name AS product,
    p.category,
    i.name AS ingredient,
    ri.amount_kg
FROM products AS p INNER JOIN recipes AS r
    ON p.id = r.product_id INNER JOIN recipeitems AS ri
    ON r.id = ri.recipe_id INNER JOIN ingredients AS i
    ON ri.ingredient_id = i.id
ORDER BY p.name;

SELECT 
    i.itemnumber,
    i.name AS ingredient,
    i.stock_kg,
    i.min_stock_kg,
    (i.min_stock_kg - i.stock_kg) AS deficit_kg,
    s.name AS order_from,
    s.phone,
    s.email
FROM ingredients AS i INNER JOIN suppliers AS s
    ON i.supplier_id = s.id
WHERE i.stock_kg < i.min_stock_kg;

SELECT 
    o.id AS order_id,
    o.ordernumber,
    o.orderdate,
    s.name AS supplier,
    SUM(oi.quantity_kg * oi.price_per_kg) AS ordervalue
FROM orders AS o INNER JOIN orderitems AS oi
    ON o.id = oi.order_id INNER JOIN suppliers AS s
    ON o.supplier_id = s.id
GROUP BY o.id, o.ordernumber, o.orderdate, s.name;
