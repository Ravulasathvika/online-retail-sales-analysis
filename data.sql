
INSERT INTO Customers VALUES
(1, 'Ravi Kumar',    'Chennai'),
(2, 'Anita Sharma',  'Bangalore'),
(3, 'Rahul Verma',   'Hyderabad');


INSERT INTO Products VALUES
(101, 'Laptop',       'Electronics', 60000.00),
(102, 'Headphones',   'Electronics',  2000.00),
(103, 'Office Chair', 'Furniture',    7000.00),
(104, 'Mouse',        'Electronics',   500.00);


INSERT INTO Orders VALUES
(1001, 1, '2025-01-10'),
(1002, 2, '2025-01-15'),
(1003, 1, '2025-02-05'),
(1004, 3, '2025-02-20');


INSERT INTO Order_Items VALUES
(1001, 101, 1),   -- Ravi  → 1x Laptop
(1001, 104, 2),   -- Ravi  → 2x Mouse
(1002, 102, 3),   -- Anita → 3x Headphones
(1003, 103, 1),   -- Ravi  → 1x Office Chair
(1004, 101, 1),   -- Rahul → 1x Laptop
(1004, 102, 1);   -- Rahul → 1x Headphones
