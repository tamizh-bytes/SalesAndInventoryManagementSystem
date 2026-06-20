CREATE DATABASE  sports_store;
USE sports_store;

CREATE TABLE suppliers (
    supplier_id    INT            NOT NULL AUTO_INCREMENT,
    supplier_name  VARCHAR(100)   NOT NULL,
    contact_person VARCHAR(100)   NOT NULL,
    phone          VARCHAR(20)    NOT NULL,
    email          VARCHAR(100)   NOT NULL,
    city           VARCHAR(50)    NOT NULL,
    created_at     DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_suppliers PRIMARY KEY (supplier_id),
    CONSTRAINT uq_suppliers_phone UNIQUE (phone),
    CONSTRAINT uq_suppliers_email UNIQUE (email)
);

CREATE TABLE categories (
    category_id   INT           NOT NULL AUTO_INCREMENT,
    category_name VARCHAR(50)   NOT NULL,
    description   VARCHAR(255)      NULL,
    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT uq_categories_name UNIQUE (category_name)
);

CREATE TABLE products (
    product_id    INT            NOT NULL AUTO_INCREMENT,
    product_name  VARCHAR(100)   NOT NULL,
    category_id   INT            NOT NULL,
    brand         VARCHAR(100)   NOT NULL,
    selling_price DECIMAL(10,2)  NOT NULL,
    status        VARCHAR(20)    NOT NULL DEFAULT 'Avaliable',
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id)
        REFERENCES categories(category_id),
    CONSTRAINT chk_products_selling_price CHECK (selling_price > 0)
);

CREATE TABLE inventory (
    inventory_id    INT      NOT NULL AUTO_INCREMENT,
    product_id      INT      NOT NULL,
    stock_quantity  INT      NOT NULL DEFAULT 0,
    reorder_level   INT      NOT NULL,
    last_updated    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
                             ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_inventory PRIMARY KEY (inventory_id),
    CONSTRAINT uq_inventory_product UNIQUE (product_id),
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CONSTRAINT chk_inventory_stock_quantity CHECK (stock_quantity >= 0),
    CONSTRAINT chk_inventory_reorder_level  CHECK (reorder_level > 0)
);

CREATE TABLE customers (
    customer_id       INT          NOT NULL AUTO_INCREMENT,
    customer_name     VARCHAR(100) NOT NULL,
    phone             VARCHAR(20)  NOT NULL,
    email             VARCHAR(100) NOT NULL,
    city              VARCHAR(50)  NOT NULL,
    registration_date DATE         NOT NULL DEFAULT (CURRENT_DATE),
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_phone UNIQUE (phone),
    CONSTRAINT uq_customers_email UNIQUE (email)
);

CREATE TABLE employees (
    employee_id   INT           NOT NULL AUTO_INCREMENT,
    employee_name VARCHAR(100)  NOT NULL,
    email         VARCHAR(100)  NOT NULL,
    phone         VARCHAR(20)   NOT NULL,
    department    VARCHAR(50)   NOT NULL DEFAULT 'Sales',
    hire_date     DATE          NOT NULL,
    salary        DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email),
    CONSTRAINT uq_employees_phone UNIQUE (phone),
    CONSTRAINT chk_employees_salary CHECK (salary > 0)
);

CREATE TABLE purchase_orders (
    purchase_id   INT           NOT NULL AUTO_INCREMENT,
    supplier_id   INT           NOT NULL,
    product_id    INT           NOT NULL,
    quantity      INT           NOT NULL,
    unit_cost     DECIMAL(10,2) NOT NULL,
    purchase_date DATE          NOT NULL DEFAULT (CURRENT_DATE),
    status        VARCHAR(20)   NOT NULL DEFAULT 'Received',
    CONSTRAINT pk_purchase_orders PRIMARY KEY (purchase_id),
    CONSTRAINT fk_purchase_orders_supplier FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),
    CONSTRAINT fk_purchase_orders_product FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CONSTRAINT chk_purchase_orders_quantity  CHECK (quantity > 0),
    CONSTRAINT chk_purchase_orders_unit_cost CHECK (unit_cost > 0)
);

CREATE TABLE orders (
    order_id      INT           NOT NULL AUTO_INCREMENT,
    customer_id   INT           NOT NULL,
    employee_id   INT           NOT NULL,
    order_date    DATE          NOT NULL DEFAULT (CURRENT_DATE),
    total_amount  DECIMAL(10,2) NOT NULL,
    order_status  VARCHAR(20)   NOT NULL DEFAULT 'Completed',
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),
    CONSTRAINT chk_orders_total_amount CHECK (total_amount > 0)
);

CREATE TABLE order_items (
    order_item_id INT           NOT NULL AUTO_INCREMENT,
    order_id      INT           NOT NULL,
    product_id    INT           NOT NULL,
    quantity      INT           NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    subtotal      DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CONSTRAINT chk_order_items_quantity   CHECK (quantity > 0),
    CONSTRAINT chk_order_items_unit_price CHECK (unit_price > 0),
    CONSTRAINT chk_order_items_subtotal   CHECK (subtotal > 0)
);

CREATE TABLE payments (
    payment_id      INT           NOT NULL AUTO_INCREMENT,
    order_id        INT           NOT NULL,
    payment_amount  DECIMAL(10,2) NOT NULL,
    payment_method  VARCHAR(50)   NOT NULL,
    payment_status  VARCHAR(20)   NOT NULL DEFAULT 'Paid',
    payment_date    DATE          NOT NULL DEFAULT (CURRENT_DATE),
    CONSTRAINT pk_payments PRIMARY KEY (payment_id),
    CONSTRAINT uq_payments_order UNIQUE (order_id),
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    CONSTRAINT chk_payments_payment_amount CHECK (payment_amount > 0)
);



