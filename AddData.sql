-- Leverantörer
INSERT INTO suppliers (name, address, contactperson, phone, email)
 VALUES(
    'Willys Malmö Rosengård', 'Adlerfelts väg 2, Malmö', 'Olle Nilsson', '040-123456', 'rosengard@willys.se'),
('ICA Supermarket Värnhem', 'Lundavägen 6, Malmö', 'Hussain Daryabi', '040-654321', 'kontakt@ica-varnhem.se'),
('Stora Coop Jägersro', 'Jägersrovägen 151, Malmö', 'Vanessa Gustavsson', '040-987654', 'info@coopjagersro.se');

-- Råvaror
INSERT INTO ingredients (itemnumber, name, price_per_kg, stock_kg, min_stock_kg, supplier_id) VALUES
('R101', 'Vetemjöl', 12.50, 100.00, 40.00, 1),
('R102', 'Rågmjöl', 14.00, 6.00, 20.00, 1),
('R201', 'Strösocker', 16.00, 45.00, 20.00, 2),
('R202', 'Pärlsocker', 22.00, 3.00, 10.00, 2),
('R301', 'Smör', 85.00, 25.00, 15.00, 3),
('R302', 'Mjölk', 15.00, 30.00, 10.00, 3); 

-- Produkter
INSERT INTO products (name, category) VALUES
('Kanelbulle', 'Bulle'),
('Råglimpa', 'Bröd');

-- Recept
INSERT INTO recipes (product_id, description) VALUES
(1, 'Traditionella kanelbullar med pärlsocker'),
(2, 'Grovt matbröd på råg och vete');

-- Receptrader
INSERT INTO recipeitems (recipe_id, ingredient_id, amount_kg) VALUES
(1, 1, 0.500),
(1, 3, 0.100),
(1, 4, 0.020),
(1, 5, 0.150),
(1, 6, 0.250),
(2, 1, 0.400),
(2, 2, 0.350);

-- Beställningar
INSERT INTO orders (ordernumber, supplier_id) VALUES
('ORD-2026-001', 1),
('ORD-2026-002', 3);

-- Beställningsrader
INSERT INTO orderitems (order_id, ingredient_id, quantity_kg, price_per_kg) VALUES
(1, 1, 150.00, 12.50),
(1, 2, 30.00, 14.00),
(2, 5, 40.00, 85.00);