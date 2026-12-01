-- Create Tables
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    country VARCHAR(50),
    quality_rating DECIMAL(3,2)
);

CREATE TABLE parts (
    part_id INT PRIMARY KEY,
    part_name VARCHAR(100),
    category VARCHAR(50),
    unit_cost DECIMAL(10,2),
    supplier_id INT REFERENCES suppliers(supplier_id)
);

CREATE TABLE inventory (
    warehouse_location VARCHAR(50),
    part_id INT REFERENCES parts(part_id),
    stock_level INT,
    reorder_threshold INT,
    PRIMARY KEY (warehouse_location, part_id)
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    part_id INT REFERENCES parts(part_id),
    quantity INT,
    order_date DATE,
    expected_arrival DATE,
    actual_arrival DATE
);

-- Insert Mock Data
INSERT INTO suppliers VALUES 
(1, 'Tata AutoComp', 'India', 4.8),
(2, 'Bosch Mobility', 'Germany', 4.9),
(3, 'NeoEV Batteries', 'China', 4.2);

INSERT INTO parts VALUES 
(101, 'Lithium-Ion Cell Pack', 'Battery', 3500.00, 3),
(102, 'Regenerative Braking Rotor', 'Brakes', 450.00, 2),
(103, 'EV Motor Controller', 'Drivetrain', 1200.00, 1),
(104, 'Thermal Management Unit', 'HVAC', 800.00, 1);

INSERT INTO inventory VALUES 
('Pune_Hub', 101, 45, 100),
('Pune_Hub', 102, 320, 150),
('Chennai_Dock', 103, 85, 80),
('Chennai_Dock', 104, 210, 100);

INSERT INTO shipments VALUES 
(1001, 101, 200, '2026-10-01', '2026-10-15', '2026-10-20'),
(1002, 102, 500, '2026-10-05', '2026-10-12', '2026-10-11'),
(1003, 103, 150, '2026-11-01', '2026-11-10', NULL);

-- Query A: Supplier Reliability & Average Delivery Delay
WITH ShipmentDelays AS (
    SELECT 
        p.supplier_id,
        s.part_id,
        s.quantity,
        (s.actual_arrival - s.expected_arrival) AS days_delayed
    FROM shipments s
    JOIN parts p ON s.part_id = p.part_id
    WHERE s.actual_arrival IS NOT NULL
)
SELECT 
    sup.company_name,
    COUNT(sd.part_id) AS total_shipments,
    ROUND(AVG(sd.days_delayed), 1) AS avg_days_delayed,
    SUM(CASE WHEN sd.days_delayed > 0 THEN 1 ELSE 0 END) AS late_shipments
FROM ShipmentDelays sd
JOIN suppliers sup ON sd.supplier_id = sup.supplier_id
GROUP BY sup.company_name
ORDER BY avg_days_delayed DESC;

-- Query B: Critical Inventory Shortage Risk
SELECT 
    i.warehouse_location,
    p.part_name,
    i.stock_level,
    i.reorder_threshold,
    (i.reorder_threshold - i.stock_level) AS units_needed,
    ((i.reorder_threshold - i.stock_level) * p.unit_cost) AS restock_capital_required
FROM inventory i
JOIN parts p ON i.part_id = p.part_id
WHERE i.stock_level < i.reorder_threshold
ORDER BY restock_capital_required DESC;

-- Query C: Category Cost Ranking
SELECT 
    p.category,
    p.part_name,
    p.unit_cost,
    RANK() OVER(PARTITION BY p.category ORDER BY p.unit_cost DESC) as cost_rank_within_category
FROM parts p
ORDER BY p.category, cost_rank_within_category;
