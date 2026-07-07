CREATE DATABASE db_yuranys_castro_esthercita;
USE db_yuranys_castro_esthercita;

CREATE TABLE eco_cities (
    eco_city_id INT AUTO_INCREMENT,
    eco_city_name VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY (eco_city_id)
);

-- Tabla: Categories (Categorías)
CREATE TABLE eco_categories (
    eco_category_id INT AUTO_INCREMENT,
    eco_category_name VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY (eco_category_id)
);

-- Tabla: Distribution Centers (Centros de Distribución)
CREATE TABLE eco_distribution_centers (
    eco_center_id INT AUTO_INCREMENT,
    eco_center_name VARCHAR(100) NOT NULL UNIQUE,
    PRIMARY KEY (eco_center_id)
);

-- Tabla: Clients (Clientes)
CREATE TABLE eco_clients (
    eco_client_id INT AUTO_INCREMENT,
    eco_client_name VARCHAR(100) NOT NULL UNIQUE,
    eco_city_id INT NOT NULL,
    PRIMARY KEY (eco_client_id),
    FOREIGN KEY (eco_city_id) REFERENCES eco_cities(eco_city_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Tabla: Products (Productos)
CREATE TABLE eco_products (
    eco_product_id INT AUTO_INCREMENT,
    eco_product_name VARCHAR(100) NOT NULL,
    eco_unit_price DECIMAL(10, 2) NOT NULL,
    eco_stock INT NOT NULL DEFAULT 0,
    eco_category_id INT NOT NULL,
    PRIMARY KEY (eco_product_id),
    FOREIGN KEY (eco_category_id) REFERENCES eco_categories(eco_category_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Tabla: Orders (Pedidos)
CREATE TABLE eco_orders (
    eco_order_id VARCHAR(10),
    eco_order_date DATE NOT NULL,
    eco_client_id INT NOT NULL,
    eco_center_id INT NOT NULL,
    eco_product_id INT NOT NULL,
    eco_quantity INT NOT NULL,
    PRIMARY KEY (eco_order_id),
    FOREIGN KEY (eco_client_id) REFERENCES eco_clients(eco_client_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (eco_center_id) REFERENCES eco_distribution_centers(eco_center_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (eco_product_id) REFERENCES eco_proeco_categoriesducts(eco_product_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

SELECT * FROM eco_cities;
SELECT * FROM eco_categories;
SELECT * FROM eco_distribution_centers;
SELECT * FROM eco_products;
SELECT * FROM eco_orders;

-- CONSULTA 1
SELECT 
    p.eco_product_id AS 'Product ID',
    p.eco_product_name AS 'Product Name',
    c.eco_category_name AS 'Category',
    p.eco_stock AS 'Current Stock'
FROM 
    eco_products p
INNER JOIN 
    eco_categories c ON p.eco_category_id = c.eco_category_id
ORDER BY 
    p.eco_stock ASC;
    
-- CONSULTA 2

SELECT 
    ci.eco_city_id AS 'City ID',
    ci.eco_city_name AS 'City Name',
    COUNT(o.eco_order_id) AS 'Total Orders Placed',
    SUM(o.eco_quantity) AS 'Total Products Sold'
FROM 
    eco_orders o
INNER JOIN 
    eco_clients cl ON o.eco_client_id = cl.eco_client_id
INNER JOIN 
    eco_cities ci ON cl.eco_city_id = ci.eco_city_id
GROUP BY 
    ci.eco_city_id, ci.eco_city_name
ORDER BY 
    COUNT(o.eco_order_id) DESC; 
    
-- CONSULTA 3
SELECT 
    c.eco_category_id AS 'Category ID',
    c.eco_category_name AS 'Category Name',
    SUM(o.eco_quantity * p.eco_unit_price) AS 'Total Revenue'
FROM 
    eco_orders o
INNER JOIN 
    eco_products p ON o.eco_product_id = p.eco_product_id
INNER JOIN 
    eco_categories c ON p.eco_category_id = c.eco_category_id
GROUP BY 
    c.eco_category_id, c.eco_category_name
ORDER BY 
    SUM(o.eco_quantity * p.eco_unit_price) DESC;
    
-- CONSULTA 4
SELECT 
    p.eco_product_id AS 'Product ID',
    p.eco_product_name AS 'Product Name',
    p.eco_stock AS 'Current Stock'
FROM 
    eco_products p
WHERE 
    p.eco_stock < 10 
ORDER BY 
    p.eco_stock ASC; 
    
-- CONSULTA 5
SELECT 
    cl.eco_client_id AS 'Client ID',
    cl.eco_client_name AS 'Client Name',
    COUNT(o.eco_order_id) AS 'Total Orders Placed'
FROM 
    eco_orders o
INNER JOIN 
    eco_clients cl ON o.eco_client_id = cl.eco_client_id
GROUP BY 
    cl.eco_client_id, cl.eco_client_name
ORDER BY 
    COUNT(o.eco_order_id) DESC;
    
-- CONSULTA 6
SELECT 
    dc.eco_center_id AS 'Center ID',
    dc.eco_center_name AS 'Center Name',
    SUM(p.eco_stock * p.eco_unit_price) AS 'Total Inventory Value'
FROM 
    eco_orders o
INNER JOIN 
    eco_distribution_centers dc ON o.eco_center_id = dc.eco_center_id
INNER JOIN 
    eco_products p ON o.eco_product_id = p.eco_product_id
GROUP BY 
    dc.eco_center_id, dc.eco_center_name
ORDER BY 
    SUM(p.eco_stock * p.eco_unit_price) DESC; 
    
    
    
 