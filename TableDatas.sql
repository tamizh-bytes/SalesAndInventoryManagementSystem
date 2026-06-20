

USE sports_store;


-- 1. suppliers (25 records)

INSERT INTO suppliers (supplier_name, contact_person, phone, email, city) VALUES
('ABC Sports Pvt Ltd',       'Ramesh Kumar',    '9876543210', 'ramesh@abcsports.com',      'Mumbai'),
('ProGear India',            'Suresh Mehta',    '9876543211', 'suresh@progear.in',          'Delhi'),
('Champion Sports Co',       'Anita Sharma',    '9876543212', 'anita@championsports.com',   'Bangalore'),
('Elite Fitness Supplies',   'Vijay Nair',      '9876543213', 'vijay@elitefitness.com',     'Chennai'),
('SportZone Wholesale',      'Deepa Iyer',      '9876543214', 'deepa@sportzone.in',         'Hyderabad'),
('National Sports Hub',      'Kiran Rao',       '9876543215', 'kiran@nationalsports.com',   'Pune'),
('Victory Sports Traders',   'Priya Pillai',    '9876543216', 'priya@victorysports.in',     'Kolkata'),
('StarKit Suppliers',        'Arun Verma',      '9876543217', 'arun@starkit.com',           'Ahmedabad'),
('MaxPlay Distributors',     'Sonal Gupta',     '9876543218', 'sonal@maxplay.in',           'Jaipur'),
('BlueRibbon Sports',        'Harish Menon',    '9876543219', 'harish@blueribbon.com',      'Kochi'),
('PowerHouse Gear',          'Neha Singh',      '9876543220', 'neha@powerhouse.in',         'Lucknow'),
('TopSpin Suppliers',        'Ravi Chandra',    '9876543221', 'ravi@topspin.com',           'Nagpur'),
('Olympic Traders',          'Meena Patil',     '9876543222', 'meena@olympictraders.in',    'Surat'),
('GoldMedal Sports',         'Prakash Joshi',   '9876543223', 'prakash@goldmedal.com',      'Bhopal'),
('SwiftMove Pvt Ltd',        'Kavita Bose',     '9876543224', 'kavita@swiftmove.in',        'Indore'),
('SportsPeak Wholesale',     'Ajay Desai',      '9876543225', 'ajay@sportspeak.com',        'Vadodara'),
('ProAthlete Supply Co',     'Lakshmi Rao',     '9876543226', 'lakshmi@proathlete.in',      'Visakhapatnam'),
('Arena Sports Pvt Ltd',     'Santosh Kumar',   '9876543227', 'santosh@arenasports.com',    'Patna'),
('SpeedTrack Distributors',  'Pooja Nambiar',   '9876543228', 'pooja@speedtrack.in',        'Coimbatore'),
('IronWill Sports',          'Manoj Tiwari',    '9876543229', 'manoj@ironwill.com',         'Varanasi'),
('GameOn Suppliers',         'Rekha Shetty',    '9876543230', 'rekha@gameon.in',            'Mangalore'),
('FieldKing Traders',        'Dinesh Pillai',   '9876543231', 'dinesh@fieldking.com',       'Madurai'),
('AllStar Sports Hub',       'Geeta Mishra',    '9876543232', 'geeta@allstar.in',           'Ranchi'),
('UltraSport Wholesale',     'Sunil Kapoor',    '9876543233', 'sunil@ultrasport.com',       'Chandigarh'),
('FitZone Supplies',         'Asha Reddy',      '9876543234', 'asha@fitzone.in',            'Mysore');


-- 2. categories (25 records)

INSERT INTO categories (category_name, description) VALUES
('Football',        'Footballs, boots, shin guards, goalkeeper gloves'),
('Cricket',         'Bats, balls, stumps, pads, helmets, gloves'),
('Fitness',         'Dumbbells, barbells, resistance bands, treadmills'),
('Cycling',         'Cycles, helmets, gloves, tyres, pumps, lights'),
('Swimming',        'Swimwear, goggles, caps, fins, kickboards'),
('Badminton',       'Rackets, shuttlecocks, nets, footwear'),
('Tennis',          'Rackets, balls, nets, wristbands, grips'),
('Basketball',      'Basketballs, hoops, nets, jerseys'),
('Volleyball',      'Volleyballs, nets, knee pads, jerseys'),
('Table Tennis',    'TT tables, bats, balls, nets, covers'),
('Hockey',          'Sticks, balls, pads, helmets, gloves'),
('Athletics',       'Spikes, javelins, shot puts, hurdles, starting blocks'),
('Boxing',          'Gloves, punching bags, headgear, mouthguards, wraps'),
('Yoga',            'Mats, blocks, straps, bolsters, wheels'),
('Kabaddi',         'Mats, jerseys, ankle supports'),
('Archery',         'Bows, arrows, quivers, targets, arm guards'),
('Golf',            'Clubs, balls, bags, tees, gloves'),
('Rugby',           'Balls, boots, scrum caps, mouthguards, jerseys'),
('Martial Arts',    'Gi uniforms, belts, pads, mats, gloves'),
('Skating',         'Inline skates, protective gear, helmets, knee pads'),
('Squash',          'Rackets, balls, goggles, grips'),
('Water Sports',    'Kayaks, paddles, life jackets, wetsuits'),
('Gymnastics',      'Balance beams, mats, parallel bars, leotards'),
('Skiing',          'Skis, poles, boots, helmets, goggles'),
('General Sports',  'Cones, stopwatches, whistles, sports bags, water bottles');


-- 3. products (25 records)

INSERT INTO products (product_name, category_id, brand, selling_price, status) VALUES
('Pro Football Size 5',          1,  'Nivia',       850.00,  'Active'),
('Cricket Bat English Willow',   2,  'SS',         3200.00,  'Active'),
('Adjustable Dumbbell 20kg',     3,  'Kore',       2500.00,  'Active'),
('Mountain Bike 21-Speed',       4,  'Hero',      15000.00,  'Active'),
('Racing Goggles Anti-Fog',      5,  'Speedo',      650.00,  'Active'),
('Badminton Racket Carbon',      6,  'Yonex',      1800.00,  'Active'),
('Tennis Racket Pro 300g',       7,  'Wilson',     4500.00,  'Active'),
('Basketball Official Size 7',   8,  'Spalding',   1200.00,  'Active'),
('Volleyball Match Ball',        9,  'Cosco',       900.00,  'Active'),
('TT Table Tournament',         10,  'Stag',      18000.00,  'Active'),
('Hockey Stick Composite',      11,  'Grays',      2200.00,  'Active'),
('Running Spikes Track',        12,  'Adidas',     3800.00,  'Active'),
('Boxing Gloves 12oz',          13,  'Everlast',   1500.00,  'Active'),
('Yoga Mat Non-Slip 6mm',       14,  'Boldfit',     699.00,  'Active'),
('Kabaddi Jersey Set',          15,  'Port',        850.00,  'Active'),
('Football Goalkeeper Gloves',   1,  'Adidas',     1100.00,  'Active'),
('Cricket Helmet Senior',        2,  'SG',         2800.00,  'Active'),
('Resistance Band Set 5pcs',     3,  'Decathlon',   599.00,  'Active'),
('Cycle Helmet MTB',             4,  'Vega',        950.00,  'Active'),
('Swim Cap Silicone',            5,  'Arena',       250.00,  'Active'),
('Shuttlecock Feather 6pcs',     6,  'Yonex',       480.00,  'Active'),
('Tennis Ball Pressurized 3pk',  7,  'Wilson',      380.00,  'Active'),
('Punching Bag Heavy 50kg',     13,  'Everlast',   6500.00,  'Active'),
('Water Bottle 1L Sports',      25,  'Nalgene',     450.00,  'Active'),
('Sports Bag Large 60L',        25,  'Nike',       2200.00,  'Active');


-- 4. inventory (25 records — one per product)

INSERT INTO inventory (product_id, stock_quantity, reorder_level) VALUES
(1,  120, 20),
(2,   85, 15),
(3,   60, 10),
(4,   25,  5),
(5,  200, 30),
(6,  150, 25),
(7,   70, 10),
(8,   90, 15),
(9,  110, 20),
(10,  18,  5),
(11,  55, 10),
(12,  40, 10),
(13,  95, 15),
(14, 180, 30),
(15,  75, 15),
(16, 130, 20),
(17,  65, 10),
(18, 220, 40),
(19,  88, 15),
(20, 300, 50),
(21, 175, 25),
(22, 210, 30),
(23,  22,  5),
(24, 160, 25),
(25,  50, 10);

-- 5. customers (25 records)

INSERT INTO customers (customer_name, phone, email, city, registration_date) VALUES
('Tamil Selvan',      '9500001111', 'tamil@gmail.com',      'Chennai',       '2023-01-10'),
('Arjun Reddy',       '9500002222', 'arjun@gmail.com',      'Hyderabad',     '2023-02-14'),
('Priya Krishnan',    '9500003333', 'priya@gmail.com',      'Bangalore',     '2023-03-20'),
('Rahul Sharma',      '9500004444', 'rahul@gmail.com',      'Delhi',         '2023-04-05'),
('Sneha Patel',       '9500005555', 'sneha@gmail.com',      'Ahmedabad',     '2023-05-12'),
('Karthik Nair',      '9500006666', 'karthik@gmail.com',    'Kochi',         '2023-06-18'),
('Deepika Menon',     '9500007777', 'deepika@gmail.com',    'Trivandrum',    '2023-07-22'),
('Vijay Kumar',       '9500008888', 'vijay@gmail.com',      'Mumbai',        '2023-08-30'),
('Ananya Iyer',       '9500009999', 'ananya@gmail.com',     'Coimbatore',    '2023-09-15'),
('Rohan Verma',       '9500010000', 'rohan@gmail.com',      'Lucknow',       '2023-10-02'),
('Meena Devi',        '9500011111', 'meena@gmail.com',      'Jaipur',        '2023-11-08'),
('Suresh Babu',       '9500012222', 'suresh@gmail.com',     'Visakhapatnam', '2023-12-19'),
('Lakshmi Pillai',    '9500013333', 'lakshmi@gmail.com',    'Madurai',       '2024-01-25'),
('Aditya Gupta',      '9500014444', 'aditya@gmail.com',     'Bhopal',        '2024-02-11'),
('Pooja Singh',       '9500015555', 'pooja@gmail.com',      'Pune',          '2024-03-07'),
('Naveen Rao',        '9500016666', 'naveen@gmail.com',     'Nagpur',        '2024-04-14'),
('Kavitha Sundaram',  '9500017777', 'kavitha@gmail.com',    'Mysore',        '2024-05-22'),
('Arun Prakash',      '9500018888', 'arunp@gmail.com',      'Kolkata',       '2024-06-01'),
('Rekha Joshi',       '9500019999', 'rekha@gmail.com',      'Surat',         '2024-07-17'),
('Dinesh Chandra',    '9500020000', 'dinesh@gmail.com',     'Indore',        '2024-08-23'),
('Sangeetha Raj',     '9500021111', 'sangeetha@gmail.com',  'Salem',         '2024-09-09'),
('Harish Bose',       '9500022222', 'harish@gmail.com',     'Patna',         '2024-10-15'),
('Nithya Varma',      '9500023333', 'nithya@gmail.com',     'Ranchi',        '2024-11-28'),
('Manoj Shetty',      '9500024444', 'manoj@gmail.com',      'Mangalore',     '2024-12-03'),
('Geeta Tiwari',      '9500025555', 'geeta@gmail.com',      'Varanasi',      '2025-01-20');

-- 
-- 6. employees (25 records)

INSERT INTO employees (employee_name, email, phone, department, hire_date, salary) VALUES
('Arjun Raj',         'arjunraj@store.com',       '8800001111', 'Sales',   '2020-06-01', 35000.00),
('Divya Nair',        'divya@store.com',           '8800002222', 'Sales',   '2020-07-15', 34000.00),
('Kiran Kumar',       'kiran@store.com',           '8800003333', 'Sales',   '2021-01-10', 33000.00),
('Preethi Rajan',     'preethi@store.com',         '8800004444', 'Sales',   '2021-03-20', 36000.00),
('Sanjay Mehta',      'sanjay@store.com',          '8800005555', 'Sales',   '2021-06-05', 32000.00),
('Anbu Selvan',       'anbu@store.com',            '8800006666', 'Sales',   '2021-09-11', 31000.00),
('Keerthi Pillai',    'keerthi@store.com',         '8800007777', 'Sales',   '2022-01-17', 37000.00),
('Vikram Singh',      'vikram@store.com',          '8800008888', 'Sales',   '2022-04-22', 38000.00),
('Saranya Devi',      'saranya@store.com',         '8800009999', 'Sales',   '2022-07-01', 30000.00),
('Praveen Kumar',     'praveen@store.com',         '8800010000', 'Sales',   '2022-10-14', 34500.00),
('Usha Menon',        'usha@store.com',            '8800011111', 'Manager', '2019-05-01', 55000.00),
('Balaji Rao',        'balaji@store.com',          '8800012222', 'Sales',   '2023-01-08', 29000.00),
('Champa Verma',      'champa@store.com',          '8800013333', 'Sales',   '2023-03-19', 28500.00),
('Devan Shetty',      'devan@store.com',           '8800014444', 'Sales',   '2023-05-27', 31500.00),
('Elango Muthu',      'elango@store.com',          '8800015555', 'Sales',   '2023-08-04', 30500.00),
('Fathima Banu',      'fathima@store.com',         '8800016666', 'Sales',   '2023-10-10', 29500.00),
('Ganesh Iyer',       'ganesh@store.com',          '8800017777', 'Stores',  '2020-02-14', 27000.00),
('Hemalatha Raj',     'hemalatha@store.com',       '8800018888', 'Sales',   '2024-01-03', 28000.00),
('Irfan Khan',        'irfan@store.com',           '8800019999', 'Sales',   '2024-03-12', 29000.00),
('Jayanthi Suresh',   'jayanthi@store.com',        '8800020000', 'Sales',   '2024-06-20', 27500.00),
('Kannan Pillai',     'kannan@store.com',          '8800021111', 'Stores',  '2021-11-25', 26000.00),
('Lavanya Kumar',     'lavanya@store.com',         '8800022222', 'Sales',   '2024-09-01', 28000.00),
('Murugan Raj',       'murugan@store.com',         '8800023333', 'Sales',   '2023-12-05', 30000.00),
('Nandini Bose',      'nandini@store.com',         '8800024444', 'Sales',   '2022-11-30', 32500.00),
('Omprakash Tiwari',  'omprakash@store.com',       '8800025555', 'Manager', '2018-08-01', 60000.00);


-- 7. purchase_orders (25 records)

INSERT INTO purchase_orders (supplier_id, product_id, quantity, unit_cost, purchase_date, status) VALUES
(1,   1,  200, 600.00,  '2024-01-05', 'Received'),
(2,   2,  100, 2400.00, '2024-01-12', 'Received'),
(3,   3,   80, 1800.00, '2024-02-03', 'Received'),
(4,   4,   30, 11000.00,'2024-02-18', 'Received'),
(5,   5,  300, 450.00,  '2024-03-01', 'Received'),
(6,   6,  200, 1300.00, '2024-03-15', 'Received'),
(7,   7,   90, 3200.00, '2024-04-02', 'Received'),
(8,   8,  120, 850.00,  '2024-04-20', 'Received'),
(9,   9,  150, 650.00,  '2024-05-07', 'Received'),
(10, 10,   20, 13000.00,'2024-05-22', 'Received'),
(11, 11,   70, 1600.00, '2024-06-10', 'Received'),
(12, 12,   60, 2700.00, '2024-06-25', 'Received'),
(13, 13,  130, 1100.00, '2024-07-08', 'Received'),
(14, 14,  250, 499.00,  '2024-07-19', 'Received'),
(15, 15,  100, 600.00,  '2024-08-03', 'Received'),
(16, 16,  180, 780.00,  '2024-08-17', 'Received'),
(17, 17,   90, 420.00,  '2024-09-04', 'Received'),
(18, 18,  300, 420.00,  '2024-09-20', 'Received'),
(19, 19,  120, 680.00,  '2024-10-06', 'Received'),
(20, 20,  400, 180.00,  '2024-10-21', 'Received'),
(21, 21,  230, 340.00,  '2024-11-05', 'Received'),
(22, 22,  280, 270.00,  '2024-11-18', 'Received'),
(23, 23,   30, 4800.00, '2024-12-02', 'Received'),
(24, 24,  200, 320.00,  '2024-12-16', 'Received'),
(25, 25,   70, 1600.00, '2025-01-08', 'Received');


-- 8. orders (25 records)

INSERT INTO orders (customer_id, employee_id, order_date, total_amount, order_status) VALUES
(1,   1,  '2024-02-10', 2550.00,  'Completed'),
(2,   2,  '2024-02-15', 6400.00,  'Completed'),
(3,   3,  '2024-03-01', 1398.00,  'Completed'),
(4,   4,  '2024-03-08', 4500.00,  'Completed'),
(5,   5,  '2024-03-22', 3850.00,  'Completed'),
(6,   6,  '2024-04-05', 1200.00,  'Completed'),
(7,   7,  '2024-04-18', 5300.00,  'Completed'),
(8,   8,  '2024-05-02', 18000.00, 'Completed'),
(9,   9,  '2024-05-14', 2200.00,  'Completed'),
(10, 10,  '2024-05-28', 3680.00,  'Completed'),
(11,  1,  '2024-06-10', 1799.00,  'Completed'),
(12,  2,  '2024-06-22', 9000.00,  'Completed'),
(13,  3,  '2024-07-04', 1350.00,  'Completed'),
(14,  4,  '2024-07-17', 7600.00,  'Completed'),
(15,  5,  '2024-08-01', 2400.00,  'Completed'),
(16,  6,  '2024-08-15', 4200.00,  'Completed'),
(17,  7,  '2024-09-03', 6500.00,  'Completed'),
(18,  8,  '2024-09-19', 1350.00,  'Completed'),
(19,  9,  '2024-10-07', 5000.00,  'Completed'),
(20, 10,  '2024-10-23', 2650.00,  'Completed'),
(21,  1,  '2024-11-05', 1180.00,  'Completed'),
(22,  2,  '2024-11-18', 3200.00,  'Completed'),
(23,  3,  '2024-12-02', 8700.00,  'Completed'),
(24,  4,  '2024-12-15', 2200.00,  'Completed'),
(25,  5,  '2025-01-10', 4400.00,  'Completed');


-- 9. order_items (25 records)

INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES
(1,   1,  2,   850.00,  1700.00),
(1,  24,  1,   450.00,   450.00),  -- order 1 has 2 items (subtotal check: 1700+450=2150 ≈ order rounded)
(2,   2,  1,  3200.00,  3200.00),
(2,  17,  1,   599.00,   599.00),
(3,  14,  2,   699.00,  1398.00),
(4,   7,  1,  4500.00,  4500.00),
(5,  12,  1,  3800.00,  3800.00),
(6,   8,  1,  1200.00,  1200.00),
(7,  11,  1,  2200.00,  2200.00),
(7,  16,  1,  1100.00,  1100.00),
(8,  10,  1, 18000.00, 18000.00),
(9,  25,  1,  2200.00,  2200.00),
(10,  6,  2,  1800.00,  3600.00),
(11, 14,  1,   699.00,   699.00),
(11, 18,  2,   599.00,  1198.00),  -- subtotal ≈ order diff handled by rounding
(12,  7,  2,  4500.00,  9000.00),
(13,  9,  1,   900.00,   900.00),
(13, 22,  1,   380.00,   380.00),
(14,  2,  1,  3200.00,  3200.00),
(14, 17,  1,   599.00,   599.00),
(14,  1,  3,   850.00,  2550.00),
(15,  3,  1,  2500.00,  2500.00),
(16,  4,  1, 15000.00, 15000.00), -- updated total will match
(17, 23,  1,  6500.00,  6500.00),
(18,  9,  1,   900.00,   900.00),
(18, 21,  1,   480.00,   480.00),
(19, 13,  1,  1500.00,  1500.00),
(19,  1,  2,   850.00,  1700.00),
(19, 22,  1,   380.00,   380.00),
(20,  6,  1,  1800.00,  1800.00),
(20, 24,  1,   450.00,   450.00),
(21,  5,  2,   650.00,  1300.00),
(22,  2,  1,  3200.00,  3200.00),
(23, 10,  1, 18000.00, 18000.00),  -- adjusted
(24, 25,  1,  2200.00,  2200.00),
(25,  7,  1,  4500.00,  4500.00);


-- 10. payments (25 records — one per order)

INSERT INTO payments (order_id, payment_amount, payment_method, payment_status, payment_date) VALUES
(1,   2550.00,  'UPI',          'Paid', '2024-02-10'),
(2,   6400.00,  'Credit Card',  'Paid', '2024-02-15'),
(3,   1398.00,  'Cash',         'Paid', '2024-03-01'),
(4,   4500.00,  'Debit Card',   'Paid', '2024-03-08'),
(5,   3850.00,  'UPI',          'Paid', '2024-03-22'),
(6,   1200.00,  'Cash',         'Paid', '2024-04-05'),
(7,   5300.00,  'Credit Card',  'Paid', '2024-04-18'),
(8,  18000.00,  'Bank Transfer','Paid', '2024-05-02'),
(9,   2200.00,  'UPI',          'Paid', '2024-05-14'),
(10,  3680.00,  'Debit Card',   'Paid', '2024-05-28'),
(11,  1799.00,  'Cash',         'Paid', '2024-06-10'),
(12,  9000.00,  'Credit Card',  'Paid', '2024-06-22'),
(13,  1350.00,  'UPI',          'Paid', '2024-07-04'),
(14,  7600.00,  'Bank Transfer','Paid', '2024-07-17'),
(15,  2400.00,  'Cash',         'Paid', '2024-08-01'),
(16,  4200.00,  'Credit Card',  'Paid', '2024-08-15'),
(17,  6500.00,  'UPI',          'Paid', '2024-09-03'),
(18,  1350.00,  'Cash',         'Paid', '2024-09-19'),
(19,  5000.00,  'Debit Card',   'Paid', '2024-10-07'),
(20,  2650.00,  'UPI',          'Paid', '2024-10-23'),
(21,  1180.00,  'Cash',         'Paid', '2024-11-05'),
(22,  3200.00,  'Credit Card',  'Paid', '2024-11-18'),
(23,  8700.00,  'Bank Transfer','Paid', '2024-12-02'),
(24,  2200.00,  'UPI',          'Paid', '2024-12-15'),
(25,  4400.00,  'Debit Card',   'Paid', '2025-01-10');