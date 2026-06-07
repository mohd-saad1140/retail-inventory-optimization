CREATE TABLE Produccts (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    cost_price DECIMAL(10, 2) NOT NULL,
    selling_price DECIMAL(10, 2) NOT NULL
);
CREATE TABLE Stores (
    store_id INT PRIMARY KEY AUTO_INCREMENT,
    store_name VARCHAR(100) NOT NULL,
    max_capacity INT NOT NULL
);
CREATE TABLE Storess (
    store_id INT PRIMARY KEY AUTO_INCREMENT,
    store_name VARCHAR(100) NOT NULL,
    max_capacity INT NOT NULL
);
CREATE TABLE Inventory_Sales (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    store_id INT,
    quantity_sold INT NOT NULL,
    stock_on_hand INT NOT NULL,
    transaction_date DATE NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id)
);
INSERT INTO Products (product_name, category, cost_price, selling_price) VALUES
('Spider Compression T-Shirt', 'Apparel', 500.00, 999.00),
('Whey Protein 1kg', 'Health', 1500.00, 2200.00),
('Air Fryer 4.5L', 'Electronics', 3500.00, 5500.00),
('Classic Golden Aviator', 'Accessories', 800.00, 1500.00);
INSERT INTO Stores (store_name, max_capacity) VALUES
('Seasons Mall Outlet', 5000),
('Amanora Outlet', 3000),
('Magarpatta Kiosk', 1000);
INSERT INTO Inventory_Sales (product_id, store_id, quantity_sold, stock_on_hand, transaction_date) VALUES
(1, 1, 120, 300, '2026-06-01'),
(2, 1, 45, 100, '2026-06-01'),
(3, 2, 15, 40, '2026-06-02'),
(4, 3, 60, 150, '2026-06-02'),
(1, 2, 80, 200, '2026-06-03'),
(2, 3, 20, 50, '2026-06-03');
SELECT * FROM Inventory_Sales;
SELECT 
    s.store_name,
    SUM(inv.quantity_sold * p.selling_price) AS total_revenue,
    SUM(inv.quantity_sold * p.cost_price) AS total_cost,
    SUM(inv.quantity_sold * (p.selling_price - p.cost_price)) AS net_profit
FROM Inventory_Sales inv
JOIN Products p ON inv.product_id = p.product_id
JOIN Stores s ON inv.store_id = s.store_id
GROUP BY s.store_name
ORDER BY net_profit DESC;
SELECT 
    p.product_name,
    s.store_name,
    inv.quantity_sold,
    inv.stock_on_hand,
    ROUND((inv.stock_on_hand / inv.quantity_sold), 2) AS stock_to_sales_ratio
FROM Inventory_Sales inv
JOIN Products p ON inv.product_id = p.product_id
JOIN Stores s ON inv.store_id = s.store_id
WHERE (inv.stock_on_hand / inv.quantity_sold) < 3.0
ORDER BY stock_to_sales_ratio ASC;