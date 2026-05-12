-- ============================================================
-- E-Commerce Sales Analysis
-- seed_data.sql — Insert sample data
-- ============================================================

-- Customers
INSERT INTO customers VALUES (1, 'Alice Johnson', 'alice@email.com', 'San Francisco', 'CA', '2023-01-15');
INSERT INTO customers VALUES (2, 'Bob Smith', 'bob@email.com', 'Los Angeles', 'CA', '2023-02-20');
INSERT INTO customers VALUES (3, 'Carol White', 'carol@email.com', 'Seattle', 'WA', '2023-03-10');
INSERT INTO customers VALUES (4, 'David Lee', 'david@email.com', 'Austin', 'TX', '2023-04-05');
INSERT INTO customers VALUES (5, 'Emma Davis', 'emma@email.com', 'New York', 'NY', '2023-05-22');
INSERT INTO customers VALUES (6, 'Frank Miller', 'frank@email.com', 'Chicago', 'IL', '2023-06-18');
INSERT INTO customers VALUES (7, 'Grace Wilson', 'grace@email.com', 'Portland', 'OR', '2023-07-30');
INSERT INTO customers VALUES (8, 'Henry Moore', 'henry@email.com', 'Denver', 'CO', '2023-08-14');
INSERT INTO customers VALUES (9, 'Isla Taylor', 'isla@email.com', 'Miami', 'FL', '2023-09-09');
INSERT INTO customers VALUES (10, 'Jack Brown', 'jack@email.com', 'Boston', 'MA', '2023-10-01');
INSERT INTO customers VALUES (11, 'Karen Clark', 'karen@email.com', 'Phoenix', 'AZ', '2023-11-12');
INSERT INTO customers VALUES (12, 'Liam Hall', 'liam@email.com', 'San Diego', 'CA', '2023-12-25');
INSERT INTO customers VALUES (13, 'Mia Young', 'mia@email.com', 'Dallas', 'TX', '2024-01-08');
INSERT INTO customers VALUES (14, 'Noah King', 'noah@email.com', 'Atlanta', 'GA', '2024-02-14');
INSERT INTO customers VALUES (15, 'Olivia Scott', 'olivia@email.com', 'Nashville', 'TN', '2024-03-19');

-- Products
INSERT INTO products VALUES (1, 'Wireless Headphones', 'Electronics', 79.99, 150);
INSERT INTO products VALUES (2, 'Running Shoes', 'Footwear', 119.99, 200);
INSERT INTO products VALUES (3, 'Yoga Mat', 'Fitness', 34.99, 300);
INSERT INTO products VALUES (4, 'Coffee Maker', 'Kitchen', 59.99, 100);
INSERT INTO products VALUES (5, 'Backpack', 'Accessories', 49.99, 250);
INSERT INTO products VALUES (6, 'Mechanical Keyboard', 'Electronics', 99.99, 80);
INSERT INTO products VALUES (7, 'Water Bottle', 'Fitness', 24.99, 400);
INSERT INTO products VALUES (8, 'Desk Lamp', 'Home', 39.99, 120);
INSERT INTO products VALUES (9, 'Sunglasses', 'Accessories', 29.99, 180);
INSERT INTO products VALUES (10, 'Notebook Set', 'Stationery', 14.99, 500);

-- Orders
INSERT INTO orders VALUES (1,  1,  '2024-01-10', 'completed');
INSERT INTO orders VALUES (2,  2,  '2024-01-15', 'completed');
INSERT INTO orders VALUES (3,  3,  '2024-01-20', 'completed');
INSERT INTO orders VALUES (4,  4,  '2024-02-05', 'completed');
INSERT INTO orders VALUES (5,  5,  '2024-02-14', 'completed');
INSERT INTO orders VALUES (6,  6,  '2024-02-28', 'completed');
INSERT INTO orders VALUES (7,  1,  '2024-03-05', 'completed');
INSERT INTO orders VALUES (8,  7,  '2024-03-12', 'completed');
INSERT INTO orders VALUES (9,  8,  '2024-03-22', 'completed');
INSERT INTO orders VALUES (10, 2,  '2024-04-01', 'completed');
INSERT INTO orders VALUES (11, 9,  '2024-04-10', 'completed');
INSERT INTO orders VALUES (12, 10, '2024-04-18', 'completed');
INSERT INTO orders VALUES (13, 3,  '2024-05-02', 'completed');
INSERT INTO orders VALUES (14, 11, '2024-05-15', 'completed');
INSERT INTO orders VALUES (15, 12, '2024-05-28', 'completed');
INSERT INTO orders VALUES (16, 1,  '2024-06-03', 'completed');
INSERT INTO orders VALUES (17, 13, '2024-06-14', 'completed');
INSERT INTO orders VALUES (18, 4,  '2024-06-25', 'completed');
INSERT INTO orders VALUES (19, 14, '2024-07-04', 'completed');
INSERT INTO orders VALUES (20, 5,  '2024-07-19', 'completed');
INSERT INTO orders VALUES (21, 15, '2024-07-30', 'completed');
INSERT INTO orders VALUES (22, 6,  '2024-08-08', 'completed');
INSERT INTO orders VALUES (23, 2,  '2024-08-20', 'completed');
INSERT INTO orders VALUES (24, 7,  '2024-09-01', 'completed');
INSERT INTO orders VALUES (25, 8,  '2024-09-15', 'completed');
INSERT INTO orders VALUES (26, 1,  '2024-10-02', 'completed');
INSERT INTO orders VALUES (27, 9,  '2024-10-18', 'completed');
INSERT INTO orders VALUES (28, 10, '2024-11-05', 'completed');
INSERT INTO orders VALUES (29, 3,  '2024-11-20', 'completed');
INSERT INTO orders VALUES (30, 11, '2024-12-10', 'completed');

-- Order Items
INSERT INTO order_items VALUES (1,  1,  1, 1, 79.99);
INSERT INTO order_items VALUES (2,  1,  5, 2, 49.99);
INSERT INTO order_items VALUES (3,  2,  2, 1, 119.99);
INSERT INTO order_items VALUES (4,  3,  3, 1, 34.99);
INSERT INTO order_items VALUES (5,  3,  7, 2, 24.99);
INSERT INTO order_items VALUES (6,  4,  4, 1, 59.99);
INSERT INTO order_items VALUES (7,  5,  6, 1, 99.99);
INSERT INTO order_items VALUES (8,  6,  8, 1, 39.99);
INSERT INTO order_items VALUES (9,  7,  9, 2, 29.99);
INSERT INTO order_items VALUES (10, 7,  10, 3, 14.99);
INSERT INTO order_items VALUES (11, 8,  1, 1, 79.99);
INSERT INTO order_items VALUES (12, 9,  2, 1, 119.99);
INSERT INTO order_items VALUES (13, 10, 6, 1, 99.99);
INSERT INTO order_items VALUES (14, 11, 3, 2, 34.99);
INSERT INTO order_items VALUES (15, 12, 5, 1, 49.99);
INSERT INTO order_items VALUES (16, 13, 4, 1, 59.99);
INSERT INTO order_items VALUES (17, 14, 7, 3, 24.99);
INSERT INTO order_items VALUES (18, 15, 8, 1, 39.99);
INSERT INTO order_items VALUES (19, 16, 1, 1, 79.99);
INSERT INTO order_items VALUES (20, 17, 2, 1, 119.99);
INSERT INTO order_items VALUES (21, 18, 9, 1, 29.99);
INSERT INTO order_items VALUES (22, 19, 10, 2, 14.99);
INSERT INTO order_items VALUES (23, 20, 6, 1, 99.99);
INSERT INTO order_items VALUES (24, 21, 3, 1, 34.99);
INSERT INTO order_items VALUES (25, 22, 5, 2, 49.99);
INSERT INTO order_items VALUES (26, 23, 4, 1, 59.99);
INSERT INTO order_items VALUES (27, 24, 7, 1, 24.99);
INSERT INTO order_items VALUES (28, 25, 8, 2, 39.99);
INSERT INTO order_items VALUES (29, 26, 1, 1, 79.99);
INSERT INTO order_items VALUES (30, 27, 2, 1, 119.99);
INSERT INTO order_items VALUES (31, 28, 9, 2, 29.99);
INSERT INTO order_items VALUES (32, 29, 6, 1, 99.99);
INSERT INTO order_items VALUES (33, 30, 10, 3, 14.99);

-- Reviews
INSERT INTO reviews VALUES (1,  1,  1, 5, '2024-01-15');
INSERT INTO reviews VALUES (2,  2,  2, 4, '2024-01-20');
INSERT INTO reviews VALUES (3,  3,  3, 5, '2024-01-25');
INSERT INTO reviews VALUES (4,  4,  4, 3, '2024-02-10');
INSERT INTO reviews VALUES (5,  5,  6, 5, '2024-02-18');
INSERT INTO reviews VALUES (6,  6,  8, 4, '2024-03-05');
INSERT INTO reviews VALUES (7,  7,  9, 3, '2024-03-18');
INSERT INTO reviews VALUES (8,  8,  2, 5, '2024-03-28');
INSERT INTO reviews VALUES (9,  9,  3, 4, '2024-04-15');
INSERT INTO reviews VALUES (10, 10, 5, 2, '2024-04-22');
INSERT INTO reviews VALUES (11, 1,  9, 4, '2024-06-08');
INSERT INTO reviews VALUES (12, 2,  6, 5, '2024-08-25');
INSERT INTO reviews VALUES (13, 3,  4, 3, '2024-05-07');
INSERT INTO reviews VALUES (14, 11, 7, 4, '2024-05-20');
INSERT INTO reviews VALUES (15, 12, 8, 5, '2024-06-02');
