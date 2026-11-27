-- Rensa gamla tabeller
DROP TABLE IF EXISTS orderitems;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS recipeitems;
DROP TABLE IF EXISTS recipes;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS ingredients;
DROP TABLE IF EXISTS suppliers;

CREATE TABLE suppliers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(60) NOT NULL,
    address VARCHAR(100) NOT NULL,
    contactperson VARCHAR(60) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(128) NOT NULL UNIQUE
);

CREATE TABLE ingredients (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    itemnumber VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(60) NOT NULL,
    price_per_kg NUMERIC(8,2) NOT NULL,
    stock_kg NUMERIC(8,2) NOT NULL DEFAULT 0.00,
    min_stock_kg NUMERIC(8,2) NOT NULL DEFAULT 5.00,
    supplier_id INTEGER NOT NULL,
    CONSTRAINT fk_supplier FOREIGN KEY(supplier_id) REFERENCES suppliers(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(60) NOT NULL UNIQUE,
    category VARCHAR(40) NOT NULL
);

CREATE TABLE recipes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER NOT NULL UNIQUE,
    description VARCHAR(1024) NULL,
    CONSTRAINT fk_product FOREIGN KEY(product_id) REFERENCES products(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE recipeitems (
    recipe_id INTEGER NOT NULL,
    ingredient_id INTEGER NOT NULL,
    amount_kg NUMERIC(8,3) NOT NULL,
    CONSTRAINT pk_recipeitems PRIMARY KEY(recipe_id, ingredient_id),
    CONSTRAINT fk_recipe FOREIGN KEY(recipe_id) REFERENCES recipes(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_ingredient FOREIGN KEY(ingredient_id) REFERENCES ingredients(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    ordernumber VARCHAR(30) NOT NULL UNIQUE,
    orderdate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    supplier_id INTEGER NOT NULL,
    CONSTRAINT fk_supplier FOREIGN KEY(supplier_id) REFERENCES suppliers(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE orderitems (
    order_id INTEGER NOT NULL,
    ingredient_id INTEGER NOT NULL,
    quantity_kg NUMERIC(8,2) NOT NULL,
    price_per_kg NUMERIC(8,2) NOT NULL,
    CONSTRAINT pk_orderitems PRIMARY KEY(order_id, ingredient_id),
    CONSTRAINT fk_order FOREIGN KEY(order_id) REFERENCES orders(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_ingredient FOREIGN KEY(ingredient_id) REFERENCES ingredients(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);