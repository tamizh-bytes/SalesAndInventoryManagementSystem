-- =====================================================
--  Dispaly All the tables...
-- =====================================================


SELECT * FROM categories;

SELECT * FROM customers;

SELECT * FROM employees;

SELECT * FROM inventory;

SELECT * FROM order_items;

SELECT * FROM orders;

SELECT * FROM payments;

SELECT * FROM products;

SELECT * FROM purchase_orders;

SELECT * FROM suppliers;


-- =====================================================
-- LEVEL 1: BASIC QUERIES (1-6)
-- =====================================================

-- 1. Display all customers.
Select * From customers;

-- 2. Display all products with their selling price.
Select product_name, selling_price From products;

-- 3. Show products belonging to a specific category.
Select p.product_name, c.category_name
From products p
Join categories c On p.category_id = c.category_id
Where c.category_name = 'Cricket';

-- 4. Find products whose selling price is greater than ₹1000.
Select product_name, selling_price
From products
Where selling_price > 1000;

-- 5. Display all orders placed today.
Select * From orders
Where order_date = Current_date();

-- 6. Show products with stock quantity less than 20.
Select p.product_name, i.stock_quantity
From products p
Join inventory i On p.product_id = i.product_id
Where i.stock_quantity < 20;


-- =====================================================
-- LEVEL 2: DML OPERATIONS (7-11)
-- =====================================================

-- 7. Insert a new customer record.
Insert Into customers (customer_name, phone, email, city)
Values ('Surya Prakash', '9500099001', 'surya@gmail.com', 'Chennai');

-- 8. Insert a new product.
Insert Into products (product_name, category_id, brand, selling_price, status)
Values ('Cricket Ball Leather', 2, 'SG', 450.00, 'Active');

-- 9. Update the selling price of a product.
Update products
Set selling_price = 950.00
Where product_name = 'Pro Football Size 5';

-- 10. Increase inventory stock by 50 for a product.
Update inventory
Set stock_quantity = stock_quantity + 50
Where product_id = 1;

-- 11. Delete a customer who never placed an order.
Delete From customers
Where customer_id Not In (
    Select Distinct customer_id From orders
);


-- =====================================================
-- LEVEL 3: AGGREGATE FUNCTIONS (12-16)
-- =====================================================

-- 12. Find total revenue generated.
Select Sum(payment_amount) As total_revenue
From payments
Where payment_status = 'Paid';

-- 13. Find average product price.
Select Round(Avg(selling_price), 2) As average_price
From products;

-- 14. Find highest payment amount.
Select Max(payment_amount) As highest_payment
From payments;

-- 15. Count total customers.
Select Count(*) As total_customers
From customers;

-- 16. Find minimum stock quantity available.
Select Min(stock_quantity) As minimum_stock
From inventory;


-- =====================================================
-- LEVEL 4: GROUP BY & HAVING (17-21)
-- =====================================================

-- 17. Count products in each category.
Select c.category_name, Count(p.product_id) As total_products
From categories c
Left Join products p On c.category_id = p.category_id
Group By c.category_name
Order By total_products Desc;

-- 18. Calculate total sales handled by each employee.
Select e.employee_name, Sum(o.total_amount) As total_sales
From employees e
Join orders o On e.employee_id = o.employee_id
Group By e.employee_name
Order By total_sales Desc;

-- 19. Count orders placed by each customer.
Select c.customer_name, Count(o.order_id) As total_orders
From customers c
Join orders o On c.customer_id = o.customer_id
Group By c.customer_name
Order By total_orders Desc;

-- 20. Show categories having more than 5 products.
Select c.category_name, Count(p.product_id) As total_products
From categories c
Join products p On c.category_id = p.category_id
Group By c.category_name
Having Count(p.product_id) > 5;

-- 21. Show employees whose total sales exceed ₹50,000.
Select e.employee_name, Sum(o.total_amount) As total_sales
From employees e
Join orders o On e.employee_id = o.employee_id
Group By e.employee_name
Having Sum(o.total_amount) > 50000;


-- =====================================================
-- LEVEL 5: JOINS (22-26)
-- =====================================================

-- 22. Display customer names with their orders.
Select c.customer_name, o.order_id, o.order_date, o.total_amount, o.order_status
From customers c
Join orders o On c.customer_id = o.customer_id
Order By o.order_date Desc;

-- 23. Display orders with employee names.
Select o.order_id, e.employee_name, o.order_date, o.total_amount, o.order_status
From orders o
Join employees e On o.employee_id = e.employee_id
Order By o.order_date Desc;

-- 24. Display products with category names.
Select p.product_name, c.category_name, p.brand, p.selling_price, p.status
From products p
Join categories c On p.category_id = c.category_id
Order By c.category_name;

-- 25. Display payments along with customer names.
Select c.customer_name, o.order_id, py.payment_amount,
       py.payment_method, py.payment_status, py.payment_date
From payments py
Join orders o On py.order_id = o.order_id
Join customers c On o.customer_id = c.customer_id
Order By py.payment_date Desc;

-- 26. Display suppliers and products purchased from them.
Select s.supplier_name, p.product_name, po.quantity,
       po.unit_cost, po.purchase_date, po.status
From purchase_orders po
Join suppliers s On po.supplier_id = s.supplier_id
Join products p On po.product_id = p.product_id
Order By po.purchase_date Desc;


-- =====================================================
-- LEVEL 6: SUBQUERIES (27-31)
-- =====================================================

-- 27. Find the product with the highest selling price.
Select product_name, selling_price
From products
Where selling_price = (
    Select Max(selling_price) From products
);

-- 28. Find customers who placed more orders than the average customer.
Select c.customer_name, Count(o.order_id) As total_orders
From customers c
Join orders o On c.customer_id = o.customer_id
Group By c.customer_name
Having Count(o.order_id) > (
    Select Avg(order_count)
    From (
        Select Count(order_id) As order_count
        From orders
        Group By customer_id
    ) As avg_orders
);

-- 29. Find employees whose sales are above average.
Select e.employee_name, Sum(o.total_amount) As total_sales
From employees e
Join orders o On e.employee_id = o.employee_id
Group By e.employee_name
Having Sum(o.total_amount) > (
    Select Avg(emp_sales)
    From (
        Select Sum(total_amount) As emp_sales
        From orders
        Group By employee_id
    ) As avg_sales
);

-- 30. Find the category with the highest number of products.
Select c.category_name, Count(p.product_id) As total_products
From categories c
Join products p On c.category_id = p.category_id
Group By c.category_name
Having Count(p.product_id) = (
    Select Max(product_count)
    From (
        Select Count(product_id) As product_count
        From products
        Group By category_id
    ) As max_cat
);

-- 31. Find products whose stock quantity is below average stock.
Select p.product_name, i.stock_quantity
From products p
Join inventory i On p.product_id = i.product_id
Where i.stock_quantity < (
    Select Avg(stock_quantity) From inventory
)
Order By i.stock_quantity Asc;


-- =====================================================
-- LEVEL 7: CASE, IF, EXISTS, IN, ANY, ALL (32-41)
-- =====================================================

-- 32. Display stock status using CASE.
Select p.product_name, i.stock_quantity,
    Case
        When i.stock_quantity < 20  Then 'Low Stock'
        When i.stock_quantity < 100 Then 'Medium Stock'
        Else 'Sufficient Stock'
    End As stock_status
From products p
Join inventory i On p.product_id = i.product_id;

-- 33. Display payment classification using CASE.
Select order_id, payment_amount,
    Case
        When payment_amount < 1000             Then 'Small Payment'
        When payment_amount Between 1000 And 5000 Then 'Medium Payment'
        Else 'Large Payment'
    End As payment_category
From payments;

-- 34. Display product status using IF().
Select product_name, selling_price,
    If(selling_price > 2000, 'Expensive', 'Affordable') As price_status
From products;

-- 35. Display inventory status using IF().
Select p.product_name, i.stock_quantity, i.reorder_level,
    If(i.stock_quantity <= i.reorder_level, 'Reorder Needed', 'Stock Available') As inventory_status
From products p
Join inventory i On p.product_id = i.product_id;

-- 36. Display employee performance using IF().
Select e.employee_name, Sum(o.total_amount) As total_sales,
    If(
        Sum(o.total_amount) > (
            Select Avg(emp_sales)
            From (
                Select Sum(total_amount) As emp_sales
                From orders
                Group By employee_id
            ) As avg_tbl
        ),
        'Top Performer',
        'Average Performer'
    ) As performance
From employees e
Join orders o On e.employee_id = o.employee_id
Group By e.employee_name;

-- 37. Find customers who have placed at least one order. (EXISTS)
Select customer_name
From customers c
Where Exists (
    Select 1 From orders o
    Where o.customer_id = c.customer_id
);

-- 38. Find products that have been sold at least once. (EXISTS)
Select product_name
From products p
Where Exists (
    Select 1 From order_items oi
    Where oi.product_id = p.product_id
);

-- 39. Find products belonging to selected categories. (IN)
Select p.product_name, c.category_name, p.selling_price
From products p
Join categories c On p.category_id = c.category_id
Where c.category_name In ('Cricket', 'Football', 'Badminton');

-- 40. Find products priced higher than ANY product in a chosen category. (ANY)
Select product_name, selling_price
From products
Where selling_price > Any (
    Select selling_price
    From products
    Where category_id = (
        Select category_id From categories Where category_name = 'Fitness'
    )
);

-- 41. Find products priced higher than ALL products in a chosen category. (ALL)
Select product_name, selling_price
From products
Where selling_price > All (
    Select selling_price
    From products
    Where category_id = (
        Select category_id From categories Where category_name = 'Fitness'
    )
);


-- =====================================================
-- LEVEL 8: WINDOW FUNCTIONS (42-45)
-- =====================================================

-- 42. Rank employees based on total sales using RANK().
Select e.employee_name,
       Sum(o.total_amount) As total_sales,
       Rank() Over (Order By Sum(o.total_amount) Desc) As sales_rank
From employees e
Join orders o On e.employee_id = o.employee_id
Group By e.employee_name;

-- 43. Assign row numbers to products ordered by price.
Select Row_number() Over (Order By selling_price Desc) As row_num,
       product_name,
       selling_price
From products;

-- 44. Display previous payment amount using LAG().
Select payment_id, order_id, payment_amount,
       Lag(payment_amount) Over (Order By payment_date) As previous_payment
From payments;

-- 45. Display next payment amount using LEAD().
Select payment_id, order_id, payment_amount,
       Lead(payment_amount) Over (Order By payment_date) As next_payment
From payments;


-- =====================================================
-- LEVEL 9: VIEWS & INDEXES (46-53)
-- =====================================================

-- 46. Create a view showing customer order details.
Create View vw_customer_order_details As
Select c.customer_name, c.city, o.order_id, o.order_date,
       o.total_amount, o.order_status
From customers c
Join orders o On c.customer_id = o.customer_id;

-- 47. Create a view showing inventory status.
Create View vw_inventory_status As
Select p.product_name, c.category_name, i.stock_quantity, i.reorder_level,
    Case
        When i.stock_quantity < 20  Then 'Low Stock'
        When i.stock_quantity < 100 Then 'Medium Stock'
        Else 'Sufficient Stock'
    End As stock_status
From inventory i
Join products p On i.product_id = p.product_id
Join categories c On p.category_id = c.category_id;

-- 48. Create a view showing monthly sales report.
Create View vw_monthly_sales_report As
Select Date_format(o.order_date, '%Y-%m') As sales_month,
       Count(o.order_id)                  As total_orders,
       Sum(o.total_amount)                As total_revenue
From orders o
Group By Date_format(o.order_date, '%Y-%m')
Order By sales_month;

-- 49. Create a view showing employee sales performance.
Create View vw_employee_sales_performance As
Select e.employee_name, e.department,
       Count(o.order_id)      As total_orders,
       Sum(o.total_amount)    As total_sales
From employees e
Join orders o On e.employee_id = o.employee_id
Group By e.employee_name, e.department;

-- 50. Create an index on product_name.
Create Index idx_product_name On products(product_name);

-- 51. Create an index on customer_name.
Create Index idx_customer_name On customers(customer_name);

-- 52. Create a composite index on (product_id, stock_quantity).
Create Index idx_product_stock On inventory(product_id, stock_quantity);

-- 53. Create a composite index on (customer_id, order_date).
Create Index idx_customer_order_date On orders(customer_id, order_date);


-- =====================================================
-- LEVEL 10: PROCEDURES, FUNCTIONS & TRIGGERS (54-60)
-- =====================================================

-- 54. Procedure to display all orders placed by a customer.
Delimiter $$
Create Procedure sp_get_customer_orders(In p_customer_id Int)
Begin
    Select o.order_id, c.customer_name, o.order_date,
           o.total_amount, o.order_status
    From orders o
    Join customers c On o.customer_id = c.customer_id
    Where o.customer_id = p_customer_id;
End$$
Delimiter ;

-- Usage:
-- Call sp_get_customer_orders(1);

-- 55. Procedure to display products under a specific category.
Delimiter $$
Create Procedure sp_get_products_by_category(In p_category_name Varchar(50))
Begin
    Select p.product_name, c.category_name, p.brand, p.selling_price, p.status
    From products p
    Join categories c On p.category_id = c.category_id
    Where c.category_name = p_category_name;
End$$
Delimiter ;

-- Usage:
-- Call sp_get_products_by_category('Cricket');

-- 56. Function to calculate GST (18%).
Delimiter $$
Create Function fn_calculate_gst(p_price Decimal(10,2))
Returns Decimal(10,2)
Deterministic
Begin
    Return Round(p_price * 0.18, 2);
End$$
Delimiter ;

-- Usage:
-- Select product_name, selling_price, fn_calculate_gst(selling_price) As gst_amount From products;

-- 57. Function to calculate discount amount.
Delimiter $$
Create Function fn_calculate_discount(p_price Decimal(10,2), p_discount_pct Decimal(5,2))
Returns Decimal(10,2)
Deterministic
Begin
    Return Round(p_price * (p_discount_pct / 100), 2);
End$$
Delimiter ;

-- Usage:
-- Select product_name, selling_price, fn_calculate_discount(selling_price, 10) As discount_amount From products;

-- 58. Trigger to decrease inventory stock after an order item is inserted.
Delimiter $$
Create Trigger trg_decrease_inventory
After Insert On order_items
For Each Row
Begin
    Update inventory
    Set stock_quantity = stock_quantity - New.quantity,
        last_updated   = Current_timestamp()
    Where product_id = New.product_id;
End$$
Delimiter ;

-- 59. Trigger to increase inventory stock after a purchase order is inserted.
Delimiter $$
Create Trigger trg_increase_inventory
After Insert On purchase_orders
For Each Row
Begin
    Update inventory
    Set stock_quantity = stock_quantity + New.quantity,
        last_updated   = Current_timestamp()
    Where product_id = New.product_id;
End$$
Delimiter ;

-- 60. Trigger to log product price changes into an audit table.

-- First create the audit table:
Create Table product_price_audit (
    audit_id    Int          Not Null Auto_increment,
    product_id  Int          Not Null,
    old_price   Decimal(10,2) Not Null,
    new_price   Decimal(10,2) Not Null,
    changed_at  Datetime     Not Null Default Current_timestamp,
    Constraint pk_product_price_audit Primary Key (audit_id)
);

Delimiter $$
Create Trigger trg_product_price_change
After Update On products
For Each Row
Begin
    If Old.selling_price <> New.selling_price Then
        Insert Into product_price_audit (product_id, old_price, new_price, changed_at)
        Values (Old.product_id, Old.selling_price, New.selling_price, Current_timestamp());
    End If;
End$$
Delimiter ;