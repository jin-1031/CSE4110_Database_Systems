USE automobile_company;
START TRANSACTION;

INSERT INTO brand VALUES (1, 'Hyundai'), (2, 'Kia'), (3, 'Genesis'), (4, 'BMW'), (5, 'Mercedes-Benz'), (6, 'Audi'), (7, 'Tesla'), (8, 'Porsche'), (9, 'Toyota'), (10, 'Ford');
INSERT INTO model VALUES
(1, 'Grandeur', 2024, 45000.00, 'Sedan', 1), (2, 'Sorento', 2024, 42000.00, 'SUV', 2), (3, 'G80', 2025, 65000.00, 'Sedan', 3), (4, 'GV80', 2025, 75000.00, 'SUV', 3),
(5, '3 Series', 2024, 58000.00, 'Sedan', 4), (6, '4 Series Convertible', 2024, 72000.00, 'Convertible', 4), (7, 'E-Class', 2025, 80000.00, 'Sedan', 5),
(8, 'CLE Cabriolet', 2024, 85000.00, 'Convertible', 5), (9, 'Model Y', 2024, 60000.00, 'SUV', 7), (10, 'Tundra', 2024, 55000.00, 'Truck', 9), (11, '911 Carrera Cabriolet', 2025, 150000.00, 'Convertible', 8);
INSERT INTO manufacturing_plant VALUES (1, 'Ulsan Plant 1', 'Ulsan', 'Assembly'), (2, 'Ulsan Plant 2', 'Ulsan', 'Assembly'), (3, 'Sohari Plant', 'Gwangmyeong', 'Assembly'), (4, 'Munich Factory', 'Munich', 'Assembly'), (5, 'Stuttgart Factory', 'Stuttgart', 'Assembly'), (6, 'Gigafactory Shanghai', 'Shanghai', 'EV Assembly'), (7, 'Stuttgart-Zuffenhausen', 'Stuttgart', 'Sports Car Assembly'), (8, 'Toyota City Plant', 'Aichi', 'Assembly'), (9, 'Michigan Assembly', 'Wayne, USA', 'Assembly'), (10, 'Asan Plant', 'Asan', 'Assembly');
INSERT INTO supplier_plant VALUES (1, 'Getrag Transmission Plant', 'Germany', '+49-7131'), (2, 'ZF Friedrichshafen', 'Germany', '+49-7541'), (3, 'Bosch', 'Germany', '+49-711'), (4, 'Mobis Asan', 'South Korea', '+82-41'), (5, 'CATL', 'China', '+86-593'), (6, 'Brembo', 'Italy', '+39-035'), (7, 'Michelin', 'South Korea', '+82-55'), (8, 'Denso', 'Japan', '+81-566'), (9, 'Continental', 'Germany', '+49-511'), (10, 'Hankook', 'South Korea', '+82-42');
INSERT INTO dealer VALUES (1, 'Seoul Gangnam Dealer', 'Seoul', '02-123'), (2, 'Busan Marine Dealer', 'Busan', '051-987'), (3, 'Incheon Auto Square', 'Incheon', '032-111'), (4, 'BMW Daegu Dealer', 'Daegu', '053-444'), (5, 'Mercedes Hansung', 'Seoul', '02-333'), (6, 'Tesla Store Bundang', 'Gyeonggi', '031-777'), (7, 'Porsche Yongsan', 'Seoul', '02-555'), (8, 'Gwangju Motors', 'Gwangju', '062-123'), (9, 'Daejeon Dealership', 'Daejeon', '042-999'), (10, 'Ulsan Car Gallery', 'Ulsan', '052-222');

INSERT INTO customer VALUES
(1, 'John Smith', 'NY', '123', 'Male', 85000.00),     (2, 'Jane Doe', 'LA', '987', 'Female', 45000.00),
(3, 'Michael Jordan', 'CH', '111', 'Male', 250000.00), (4, 'Sarah Connor', 'TX', '333', 'Female', 65000.00),
(5, 'David Beckham', 'LN', '555', 'Male', 180000.00),  (6, 'Emma Watson', 'PR', '777', 'Female', 120000.00),
(7, 'James Bond', 'LN', '007', 'Male', 95000.00),      (8, 'Lady Gaga', 'MB', '999', 'Female', 300000.00),
(9, 'Bruce Wayne', 'GT', '888', 'Male', 500000.00),    (10, 'Peter Parker', 'QN', '222', 'Male', 35000.00);

INSERT INTO vehicle VALUES
('VIN00000000000001', '2023-04-15', 'Sold', 'Black', 'Gasoline', 'Automatic', 1, 1), ('VIN00000000000002', '2023-05-20', 'Sold', 'White', 'Hybrid', 'Automatic', 2, 3),
('VIN00000000000003', '2024-01-10', 'Sold', 'Gray', 'Gasoline', 'Automatic', 3, 2),  ('VIN00000000000004', '2024-05-20', 'Sold', 'Silver', 'Gasoline', 'Automatic', 4, 2),
('VIN00000000000005', '2024-05-15', 'Sold', 'Blue', 'Gasoline', 'Automatic', 5, 4),  ('VIN00000000000006', '2024-06-01', 'Sold', 'Red', 'Gasoline', 'Automatic', 6, 4),
('VIN00000000000007', '2024-12-20', 'Sold', 'White', 'Gasoline', 'Automatic', 7, 5), ('VIN00000000000008', '2024-06-15', 'Sold', 'Black', 'Gasoline', 'Automatic', 8, 5),
('VIN00000000000009', '2024-08-30', 'Sold', 'White', 'Electric', 'None', 9, 6),      ('VIN00000000000010', '2024-10-10', 'Sold', 'Blue', 'Gasoline', 'Automatic', 10, 8),
('VIN00000000000011', '2025-02-14', 'Sold', 'Silver', 'Gasoline', 'Automatic', 11, 7), ('VIN00000000000012', '2025-03-01', 'Sold', 'Gray', 'Gasoline', 'Automatic', 1, 10),
('VIN00000000000013', '2023-08-10', 'Sold', 'Black', 'Gasoline', 'Automatic', 1, 1), ('VIN00000000000014', '2024-03-11', 'Sold', 'White', 'Gasoline', 'Automatic', 1, 1),
('VIN00000000000015', '2024-07-01', 'Sold', 'Silver', 'Gasoline', 'Automatic', 1, 1), ('VIN00000000000016', '2025-01-15', 'Sold', 'Blue', 'Gasoline', 'Automatic', 1, 10),
('VIN00000000000017', '2023-09-05', 'Sold', 'Gray', 'Gasoline', 'Automatic', 5, 4),  ('VIN00000000000018', '2024-02-20', 'Sold', 'Black', 'Gasoline', 'Automatic', 5, 4),
('VIN00000000000019', '2024-07-05', 'Sold', 'Red', 'Gasoline', 'Automatic', 6, 4),   ('VIN00000000000020', '2025-05-12', 'Sold', 'White', 'Gasoline', 'Automatic', 6, 4),
('VIN00000000000021', '2023-10-01', 'Sold', 'White', 'Gasoline', 'Automatic', 7, 5),  ('VIN00000000000022', '2024-04-18', 'Sold', 'Black', 'Gasoline', 'Automatic', 7, 5),
('VIN00000000000023', '2024-07-11', 'Sold', 'Silver', 'Gasoline', 'Automatic', 8, 5),  ('VIN00000000000024', '2025-09-20', 'Sold', 'Blue', 'Gasoline', 'Automatic', 8, 5),
('VIN00000000000025', '2024-01-22', 'Sold', 'Black', 'Hybrid', 'Automatic', 2, 3),   ('VIN00000000000026', '2024-08-14', 'Sold', 'White', 'Hybrid', 'Automatic', 2, 3),
('VIN00000000000027', '2024-05-02', 'Sold', 'Gray', 'Gasoline', 'Automatic', 3, 2),   ('VIN00000000000028', '2024-11-30', 'Sold', 'Silver', 'Gasoline', 'Automatic', 3, 2),
('VIN00000000000029', '2025-07-02', 'Sold', 'Red', 'Gasoline', 'Automatic', 11, 7),  ('VIN00000000000030', '2026-01-05', 'Sold', 'Black', 'Gasoline', 'Automatic', 11, 7);

INSERT INTO supplier_part VALUES (1, 'Transmission', '2023-03-10', 1), (2, 'Transmission', '2023-05-12', 1), (3, 'Transmission', '2023-06-01', 2), (4, 'Engine Block', '2024-01-15', 4), (5, 'Brake Caliper', '2023-10-20', 6), (6, 'EV Battery Module', '2024-07-15', 5), (7, 'ECU Module', '2024-05-01', 3), (8, 'Transmission', '2023-04-15', 1), (9, 'Tire Set', '2025-01-05', 10), (10, 'Alternator', '2024-03-22', 8);
INSERT INTO install VALUES (1, 'VIN00000000000001'), (2, 'VIN00000000000002'), (3, 'VIN00000000000003'), (4, 'VIN00000000000004'), (5, 'VIN00000000000005'), (6, 'VIN00000000000007'), (7, 'VIN00000000000006'), (8, 'VIN00000000000008'), (9, 'VIN00000000000009'), (10, 'VIN00000000000011');

INSERT INTO inventory VALUES
('VIN00000000000001', 1, '2023-04-20'), ('VIN00000000000002', 2, '2023-07-25'), ('VIN00000000000003', 3, '2024-01-15'), ('VIN00000000000004', 3, '2024-05-20'), ('VIN00000000000005', 4, '2023-11-10'), ('VIN00000000000006', 4, '2024-06-25'), ('VIN00000000000007', 5, '2025-02-01'), ('VIN00000000000008', 5, '2024-06-10'), ('VIN00000000000009', 6, '2024-09-05'), ('VIN00000000000010', 8, '2024-11-11'), ('VIN00000000000011', 7, '2025-06-20'), ('VIN00000000000012', 1, '2025-03-05'),
('VIN00000000000013', 1, '2023-08-11'), ('VIN00000000000014', 1, '2024-03-12'), ('VIN00000000000015', 1, '2024-07-02'), ('VIN00000000000016', 1, '2025-01-16'), ('VIN00000000000017', 4, '2023-09-06'), ('VIN00000000000018', 4, '2024-02-21'), ('VIN00000000000019', 4, '2024-07-06'), ('VIN00000000000020', 4, '2025-05-13'), ('VIN00000000000021', 5, '2023-10-02'), ('VIN00000000000022', 5, '2024-04-19'), ('VIN00000000000023', 5, '2024-07-12'), ('VIN00000000000024', 5, '2025-09-21'), ('VIN00000000000025', 2, '2024-01-23'), ('VIN00000000000026', 2, '2024-08-15'), ('VIN00000000000027', 3, '2024-05-03'), ('VIN00000000000028', 3, '2024-12-01'), ('VIN00000000000029', 7, '2025-07-03'), ('VIN00000000000030', 7, '2026-01-06');

INSERT INTO sales_transaction VALUES
(1, '2023-07-15', 'Credit Card', 46000.00, 1, 1),  (2, '2023-08-15', 'Financing', 43000.00, 2, 2), (3, '2024-04-20', 'Cash', 66000.00, 3, 3),   (4, '2024-07-02', 'Credit Card', 73000.00, 5, 4),
(5, '2025-02-10', 'Cash', 81000.00, 6, 5),         (6, '2024-10-01', 'Financing', 61000.00, 8, 6), (7, '2024-07-15', 'Credit Card', 86000.00, 7, 5),  (8, '2025-07-22', 'Credit Card', 155000.00, 9, 7),
(9, '2026-02-14', 'Financing', 90000.00, 4, 5),    (10, '2026-05-10', 'Cash', 50000.00, 10, 9),
(11, '2023-09-01', 'Cash', 45500.00, 3, 1),        (12, '2024-04-15', 'Credit Card', 46500.00, 4, 1),
(13, '2024-07-20', 'Financing', 47000.00, 2, 1),   (14, '2025-03-01', 'Cash', 48000.00, 9, 1), -- Hyundai 트렌드 완성
(15, '2023-11-12', 'Credit Card', 59000.00, 1, 4), (16, '2024-04-05', 'Financing', 60000.00, 6, 4), -- BMW 트렌드 완성
(17, '2024-07-10', 'Cash', 74000.00, 10, 4),       (18, '2025-06-30', 'Credit Card', 75000.00, 3, 4), -- BMW Convertible 7월 트렌드 강화
(19, '2023-12-25', 'Financing', 82000.00, 8, 5),   (20, '2024-05-10', 'Cash', 83000.00, 2, 5),
(21, '2024-07-18', 'Credit Card', 87000.00, 5, 5), (22, '2025-10-11', 'Financing', 89000.00, 1, 5), -- Benz Convertible 7월 트렌드 강화
(23, '2024-03-05', 'Cash', 44000.00, 4, 2),        (24, '2024-09-22', 'Credit Card', 45000.00, 7, 2), -- Kia
(25, '2024-06-12', 'Financing', 67000.00, 6, 3),   (26, '2025-01-10', 'Cash', 68000.00, 10, 3), -- Genesis
(27, '2025-07-15', 'Credit Card', 158000.00, 5, 7), (28, '2026-02-20', 'Financing', 160000.00, 3, 7), -- Porsche 7월 트렌드 강화
(29, '2024-11-15', 'Cash', 62000.00, 2, 6),        (30, '2025-05-20', 'Credit Card', 63000.00, 7, 6); -- Tesla

INSERT INTO involves VALUES
('VIN00000000000001', 1), ('VIN00000000000002', 2), ('VIN00000000000003', 3), ('VIN00000000000005', 4), ('VIN00000000000006', 5), ('VIN00000000000007', 6), ('VIN00000000000008', 7), ('VIN00000000000011', 8), ('VIN00000000000009', 9), ('VIN00000000000012', 10),
('VIN00000000000013', 11), ('VIN00000000000014', 12), ('VIN00000000000015', 13), ('VIN00000000000016', 14), ('VIN00000000000017', 15), ('VIN00000000000018', 16), ('VIN00000000000019', 17), ('VIN00000000000020', 18), ('VIN00000000000021', 19), ('VIN00000000000022', 20),
('VIN00000000000023', 21), ('VIN00000000000024', 22), ('VIN00000000000025', 23), ('VIN00000000000026', 24), ('VIN00000000000027', 25), ('VIN00000000000028', 26), ('VIN00000000000029', 27), ('VIN00000000000030', 28);

COMMIT;
