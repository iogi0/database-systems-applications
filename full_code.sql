--------------------------------------------------------
-- 1. PART OF THE ASSIGNMENT
--------------------------------------------------------

DROP TABLE PAYMENTS CASCADE CONSTRAINTS;
DROP TABLE REVIEWS CASCADE CONSTRAINTS;
DROP TABLE RENTALS CASCADE CONSTRAINTS;
DROP TABLE ITEMS_CATEGORIES CASCADE CONSTRAINTS;
DROP TABLE ITEMS CASCADE CONSTRAINTS;
DROP TABLE CUSTOMERS CASCADE CONSTRAINTS;
DROP TABLE CATEGORIES CASCADE CONSTRAINTS;
DROP TABLE OWNERS CASCADE CONSTRAINTS;
DROP TABLE ACTIVITY_LOG CASCADE CONSTRAINTS;
DROP SEQUENCE seq_activity_log;

CREATE TABLE OWNERS (
    owner_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE,
    phone VARCHAR2(20)
);

CREATE TABLE CATEGORIES (
    categories_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL UNIQUE
);

CREATE TABLE ITEMS (
    item_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    description VARCHAR2(255),
    item_condition VARCHAR2(50),
    price_per_day NUMBER(10,2) NOT NULL,
    status VARCHAR2(50),
    owner_id NUMBER CONSTRAINT fk_items_owner REFERENCES OWNERS(owner_id)
);

CREATE TABLE ITEMS_CATEGORIES (
    categories_id NUMBER CONSTRAINT fk_ic_categories REFERENCES CATEGORIES(categories_id),
    item_id NUMBER CONSTRAINT fk_ic_items REFERENCES ITEMS(item_id),
    CONSTRAINT pk_items_categories PRIMARY KEY (categories_id, item_id)
);

CREATE TABLE CUSTOMERS (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE,
    phone VARCHAR2(20),
    created_at DATE NOT NULL
);

CREATE TABLE RENTALS (
    rental_id NUMBER PRIMARY KEY,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_price NUMBER(10,2) NOT NULL,
    status VARCHAR2(50) NOT NULL,
    customer_id NUMBER CONSTRAINT fk_rentals_customer REFERENCES CUSTOMERS(customer_id),
    item_id NUMBER CONSTRAINT fk_rentals_item REFERENCES ITEMS(item_id)
);

CREATE TABLE REVIEWS (
    review_id NUMBER PRIMARY KEY,
    rating NUMBER,
    comments VARCHAR2(255),
    customer_id NUMBER CONSTRAINT fk_reviews_customer REFERENCES CUSTOMERS(customer_id),
    rental_id NUMBER CONSTRAINT fk_reviews_rental REFERENCES RENTALS(rental_id)
);

CREATE TABLE PAYMENTS (
    payment_id NUMBER PRIMARY KEY,
    rental_id NUMBER CONSTRAINT fk_payments_rental REFERENCES RENTALS(rental_id),
    amount NUMBER(10,2) NOT NULL,
    method VARCHAR2(50),
    created_at DATE,
    status VARCHAR2(50) NOT NULL
);

INSERT ALL
    INTO OWNERS VALUES (1, 'John Smith', 'john@gmail.com', '111111111')
    INTO OWNERS VALUES (2, 'Anna Brown', 'anna@gmail.com', '222222222')
    INTO OWNERS VALUES (3, 'Peter Novak', 'peter@gmail.com', '333333333')
    INTO OWNERS VALUES (4, 'Eva White', 'eva@gmail.com', '444444444')
    INTO OWNERS VALUES (5, 'Mark Green', 'mark@gmail.com', '555555555')
    INTO OWNERS VALUES (6, 'Tom Black', 'tom@gmail.com', '666666666')
    INTO OWNERS VALUES (7, 'Lucy Gray', 'lucy@gmail.com', '777777777')
    INTO OWNERS VALUES (8, 'David Blue', 'david@gmail.com', '888888888')
    INTO OWNERS VALUES (9, 'Sofia Red', 'sofia@gmail.com', '999999999')
    INTO OWNERS VALUES (10, 'Milan Yellow', 'milan@gmail.com', '101010101')
    INTO OWNERS VALUES (11, 'Lukas Orange', 'lukas@gmail.com', '121212121')
    INTO OWNERS VALUES (12, 'Nina Purple', 'nina@gmail.com', '131313131')
    INTO OWNERS VALUES (13, 'Oskar Pink', 'oskar@gmail.com', '141414141')
    INTO OWNERS VALUES (14, 'Katarina Silver', 'kat@gmail.com', '151515151')
    INTO OWNERS VALUES (15, 'Filip Gold', 'filip@gmail.com', '161616161')
SELECT * FROM dual;

INSERT ALL
    INTO CATEGORIES VALUES (1, 'Electronics')
    INTO CATEGORIES VALUES (2, 'Tools')
    INTO CATEGORIES VALUES (3, 'Furniture')
    INTO CATEGORIES VALUES (4, 'Sports')
    INTO CATEGORIES VALUES (5, 'Clothing')
    INTO CATEGORIES VALUES (6, 'Books')
    INTO CATEGORIES VALUES (7, 'Vehicles')
    INTO CATEGORIES VALUES (8, 'Gaming')
    INTO CATEGORIES VALUES (9, 'Kitchen')
    INTO CATEGORIES VALUES (10, 'Garden')
    INTO CATEGORIES VALUES (11, 'Music')
    INTO CATEGORIES VALUES (12, 'Photography')
    INTO CATEGORIES VALUES (13, 'Travel')
    INTO CATEGORIES VALUES (14, 'Fitness')
    INTO CATEGORIES VALUES (15, 'Office')
SELECT * FROM dual;

INSERT ALL
    INTO ITEMS VALUES (1, 'Laptop', 'Dell XPS', 'good', 50, 'available', 1)
    INTO ITEMS VALUES (2, 'Drill', 'Bosch drill', 'used', 20, 'available', 2)
    INTO ITEMS VALUES (3, 'Chair', 'Office chair', 'good', 10, 'available', 3)
    INTO ITEMS VALUES (4, 'Bike', 'Mountain bike', 'used', 30, 'available', 4)
    INTO ITEMS VALUES (5, 'Camera', 'Canon DSLR', 'good', 40, 'available', 5)
    INTO ITEMS VALUES (6, 'Guitar', 'Acoustic guitar', 'good', 25, 'available', 6)
    INTO ITEMS VALUES (7, 'Tablet', 'iPad', 'good', 35, 'available', 7)
    INTO ITEMS VALUES (8, 'Printer', 'HP printer', 'used', 15, 'available', 8)
    INTO ITEMS VALUES (9, 'Desk', 'Wooden desk', 'good', 20, 'available', 9)
    INTO ITEMS VALUES (10, 'Tent', 'Camping tent', 'good', 30, 'available', 10)
    INTO ITEMS VALUES (11, 'Microphone', 'USB mic', 'good', 15, 'available', 11)
    INTO ITEMS VALUES (12, 'Monitor', '4K monitor', 'good', 45, 'available', 12)
    INTO ITEMS VALUES (13, 'Treadmill', 'Fitness treadmill', 'used', 60, 'available', 13)
    INTO ITEMS VALUES (14, 'Projector', 'HD projector', 'good', 55, 'available', 14)
    INTO ITEMS VALUES (15, 'Camera lens', 'Zoom lens', 'good', 25, 'available', 15)
SELECT * FROM dual;

INSERT ALL
    INTO ITEMS_CATEGORIES VALUES (1, 1)
    INTO ITEMS_CATEGORIES VALUES (2, 2)
    INTO ITEMS_CATEGORIES VALUES (3, 3)
    INTO ITEMS_CATEGORIES VALUES (4, 4)
    INTO ITEMS_CATEGORIES VALUES (12, 5)
    INTO ITEMS_CATEGORIES VALUES (11, 6)
    INTO ITEMS_CATEGORIES VALUES (1, 7)
    INTO ITEMS_CATEGORIES VALUES (8, 8)
    INTO ITEMS_CATEGORIES VALUES (15, 9)
    INTO ITEMS_CATEGORIES VALUES (10, 10)
    INTO ITEMS_CATEGORIES VALUES (11, 11)
    INTO ITEMS_CATEGORIES VALUES (1, 12)
    INTO ITEMS_CATEGORIES VALUES (14, 13)
    INTO ITEMS_CATEGORIES VALUES (1, 14)
    INTO ITEMS_CATEGORIES VALUES (12, 15)
SELECT * FROM dual;

INSERT ALL
    INTO CUSTOMERS VALUES (1, 'Client A', 'a@mail.com', '100000001', SYSDATE)
    INTO CUSTOMERS VALUES (2, 'Client B', 'b@mail.com', '100000002', SYSDATE)
    INTO CUSTOMERS VALUES (3, 'Client C', 'c@mail.com', '100000003', SYSDATE)
    INTO CUSTOMERS VALUES (4, 'Client D', 'd@mail.com', '100000004', SYSDATE)
    INTO CUSTOMERS VALUES (5, 'Client E', 'e@mail.com', '100000005', SYSDATE)
    INTO CUSTOMERS VALUES (6, 'Client F', 'f@mail.com', '100000006', SYSDATE)
    INTO CUSTOMERS VALUES (7, 'Client G', 'g@mail.com', '100000007', SYSDATE)
    INTO CUSTOMERS VALUES (8, 'Client H', 'h@mail.com', '100000008', SYSDATE)
    INTO CUSTOMERS VALUES (9, 'Client I', 'i@mail.com', '100000009', SYSDATE)
    INTO CUSTOMERS VALUES (10, 'Client J', 'j@mail.com', '100000010', SYSDATE)
    INTO CUSTOMERS VALUES (11, 'Client K', 'k@mail.com', '100000011', SYSDATE)
    INTO CUSTOMERS VALUES (12, 'Client L', 'l@mail.com', '100000012', SYSDATE)
    INTO CUSTOMERS VALUES (13, 'Client M', 'm@mail.com', '100000013', SYSDATE)
    INTO CUSTOMERS VALUES (14, 'Client N', 'n@mail.com', '100000014', SYSDATE)
    INTO CUSTOMERS VALUES (15, 'Client O', 'o@mail.com', '100000015', SYSDATE)
SELECT * FROM dual;

INSERT ALL
    INTO RENTALS VALUES (1, SYSDATE, SYSDATE+5, 100, 'active', 1, 1)
    INTO RENTALS VALUES (2, SYSDATE, SYSDATE+3, 60, 'active', 2, 2)
    INTO RENTALS VALUES (3, SYSDATE, SYSDATE+2, 30, 'active', 3, 3)
    INTO RENTALS VALUES (4, SYSDATE, SYSDATE+4, 120, 'active', 4, 4)
    INTO RENTALS VALUES (5, SYSDATE, SYSDATE+1, 40, 'active', 5, 5)
    INTO RENTALS VALUES (6, SYSDATE, SYSDATE+6, 150, 'active', 6, 6)
    INTO RENTALS VALUES (7, SYSDATE, SYSDATE+7, 200, 'active', 7, 7)
    INTO RENTALS VALUES (8, SYSDATE, SYSDATE+3, 45, 'active', 8, 8)
    INTO RENTALS VALUES (9, SYSDATE, SYSDATE+2, 50, 'active', 9, 9)
    INTO RENTALS VALUES (10, SYSDATE, SYSDATE+5, 90, 'active', 10, 10)
    INTO RENTALS VALUES (11, SYSDATE, SYSDATE+4, 75, 'active', 11, 11)
    INTO RENTALS VALUES (12, SYSDATE, SYSDATE+2, 110, 'active', 12, 12)
    INTO RENTALS VALUES (13, SYSDATE, SYSDATE+6, 300, 'active', 13, 13)
    INTO RENTALS VALUES (14, SYSDATE, SYSDATE+3, 180, 'active', 14, 14)
    INTO RENTALS VALUES (15, SYSDATE, SYSDATE+1, 60, 'active', 15, 15)
SELECT * FROM dual;

INSERT ALL
    INTO REVIEWS VALUES (1, 5, 'Great', 1, 1)
    INTO REVIEWS VALUES (2, 4, 'Good', 2, 2)
    INTO REVIEWS VALUES (3, 3, 'OK', 3, 3)
    INTO REVIEWS VALUES (4, 5, 'Excellent', 4, 4)
    INTO REVIEWS VALUES (5, 2, 'Bad', 5, 5)
    INTO REVIEWS VALUES (6, 4, 'Nice', 6, 6)
    INTO REVIEWS VALUES (7, 5, 'Perfect', 7, 7)
    INTO REVIEWS VALUES (8, 3, 'Average', 8, 8)
    INTO REVIEWS VALUES (9, 4, 'Good', 9, 9)
    INTO REVIEWS VALUES (10, 5, 'Excellent', 10, 10)
    INTO REVIEWS VALUES (11, 4, 'Good', 11, 11)
    INTO REVIEWS VALUES (12, 3, 'OK', 12, 12)
    INTO REVIEWS VALUES (13, 5, 'Outstanding', 13, 13)
    INTO REVIEWS VALUES (14, 4, 'Very good', 14, 14)
    INTO REVIEWS VALUES (15, 2, 'Not great', 15, 15)
SELECT * FROM dual;

INSERT ALL
    INTO PAYMENTS VALUES (1, 1, 100, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (2, 2, 60, 'cash', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (3, 3, 30, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (4, 4, 120, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (5, 5, 40, 'cash', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (6, 6, 150, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (7, 7, 200, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (8, 8, 45, 'cash', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (9, 9, 50, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (10, 10, 90, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (11, 11, 75, 'cash', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (12, 12, 110, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (13, 13, 300, 'card', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (14, 14, 180, 'cash', SYSDATE, 'paid')
    INTO PAYMENTS VALUES (15, 15, 60, 'card', SYSDATE, 'paid')
SELECT * FROM dual;

COMMIT;

--------------------------------------------------------
-- 2. PART OF THE ASSIGNMENT
--------------------------------------------------------

-- (2b) 2 views with a non-trivial select on a single table;
-- Uses functions, string operations, and filtering by email domain

-- View 1: Customers with name formatted in uppercase, filtered using the LIKE clause (mail.com only)
CREATE OR REPLACE VIEW v_customers_mail_domain AS
SELECT 
    customer_id, 
    UPPER(name) AS customer_name_upper, 
    email, 
    phone,
    TO_CHAR(created_at, 'DD.MM.YYYY') AS registered_date
FROM CUSTOMERS
WHERE email LIKE '%@mail.com';

-- View 2: Items in good condition with a hypothetical 10% discount calculated (arithmetic operator and ROUND function)
CREATE OR REPLACE VIEW v_items_discounted AS
SELECT 
    item_id, 
    name, 
    item_condition, 
    price_per_day AS original_price,
    ROUND(price_per_day * 0.9, 2) AS discounted_price
FROM ITEMS
WHERE item_condition = 'good' 
  AND price_per_day BETWEEN 20 AND 100;

-- test by selecting all records from the views
SELECT * FROM v_customers_mail_domain;
SELECT * FROM v_items_discounted;


-- (3b) 3 views with table joins;
-- Uses INNER JOIN and LEFT OUTER JOIN

-- View 3: Detailed rental listing (join of RENTALS, CUSTOMERS, and ITEMS tables) using INNER JOIN
CREATE OR REPLACE VIEW v_rental_details AS
SELECT 
    r.rental_id, 
    c.name AS customer_name, 
    i.name AS item_name, 
    r.start_date, 
    r.end_date, 
    r.total_price
FROM RENTALS r
INNER JOIN CUSTOMERS c ON r.customer_id = c.customer_id
INNER JOIN ITEMS i ON r.item_id = i.item_id;

-- View 4: Listing of items and their categories. Uses a join of ITEMS, ITEMS_CATEGORIES, and CATEGORIES tables.
CREATE OR REPLACE VIEW v_items_with_categories AS
SELECT 
    i.item_id, 
    i.name AS item_name, 
    c.name AS category_name
FROM ITEMS i
INNER JOIN ITEMS_CATEGORIES ic ON i.item_id = ic.item_id
INNER JOIN CATEGORIES c ON ic.categories_id = c.categories_id;

-- View 5: List of owners and their items using LEFT OUTER JOIN (shows the owner even if they currently have no item listed;
-- in our data all owners do, but the LEFT JOIN logic is preserved)
CREATE OR REPLACE VIEW v_owners_and_items AS
SELECT 
    o.owner_id, 
    o.name AS owner_name, 
    o.email, 
    i.name AS item_name, 
    i.status
FROM OWNERS o
LEFT OUTER JOIN ITEMS i ON o.owner_id = i.owner_id;

-- test by selecting all records from the views
SELECT * FROM v_rental_details;
SELECT * FROM v_items_with_categories;
SELECT * FROM v_owners_and_items;


-- (2b) 2 views using aggregate functions or grouping;
-- Uses GROUP BY, HAVING, SUM, AVG, and COUNT

-- View 6: Total rental revenue per customer, where total spending exceeds 100
CREATE OR REPLACE VIEW v_customer_total_spent AS
SELECT 
    c.customer_id, 
    c.name, 
    COUNT(r.rental_id) AS total_rentals, 
    SUM(r.total_price) AS total_spent
FROM CUSTOMERS c
INNER JOIN RENTALS r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(r.total_price) > 100;

-- View 7: Average rating per item (joining ITEMS, RENTALS, REVIEWS)
CREATE OR REPLACE VIEW v_item_avg_rating AS
SELECT 
    i.item_id, 
    i.name, 
    ROUND(AVG(rev.rating), 2) AS average_rating
FROM ITEMS i
INNER JOIN RENTALS r ON i.item_id = r.item_id
INNER JOIN REVIEWS rev ON r.rental_id = rev.rental_id
GROUP BY i.item_id, i.name;

-- test by selecting all records from the views
SELECT * FROM v_customer_total_spent;
SELECT * FROM v_item_avg_rating;


-- (1b) 1 view using set operations;
-- Uses the UNION operator

-- View 8: Set union of all contacts in the system (Owners and Customers) into one virtual table
CREATE OR REPLACE VIEW v_all_contacts AS
SELECT name, email, phone, 'Owner' AS person_type FROM OWNERS
UNION
SELECT name, email, phone, 'Customer' AS person_type FROM CUSTOMERS;

-- test by selecting all records from the view
SELECT * FROM v_all_contacts;


-- (2b) 2 views using nested selects;
-- Uses nested SELECTs (EXISTS and a subquery in the WHERE clause)

-- View 9: Customers who have at least one rental record (using a correlated EXISTS subquery)
CREATE OR REPLACE VIEW v_active_renting_customers AS
SELECT 
    customer_id, 
    name, 
    email
FROM CUSTOMERS c
WHERE EXISTS (
    SELECT 1 
    FROM RENTALS r 
    WHERE r.customer_id = c.customer_id
);

-- View 10: Items whose rental price per day is higher than the overall average price per day
CREATE OR REPLACE VIEW v_expensive_items AS
SELECT 
    item_id, 
    name, 
    price_per_day
FROM ITEMS
WHERE price_per_day > (SELECT AVG(price_per_day) FROM ITEMS);

-- test by selecting all records from the views
SELECT * FROM v_active_renting_customers;
SELECT * FROM v_expensive_items;


-- (1b) 1 sequence for primary key generation and an insert trigger;
-- Creating sequences and a BEFORE INSERT trigger with PL/SQL

-- For demonstration purposes, we will create a helper table ACTIVITY_LOG
CREATE TABLE ACTIVITY_LOG (
    log_id NUMBER PRIMARY KEY,
    action_name VARCHAR2(100),
    action_date DATE
);

-- Creating a sequence for primary key generation (log_id)
CREATE SEQUENCE seq_activity_log
START WITH 1
INCREMENT BY 1
NOCYCLE;

-- Creating a trigger that automatically generates the primary key from the above sequence on INSERT
CREATE OR REPLACE TRIGGER trg_activity_log_pk
BEFORE INSERT ON ACTIVITY_LOG
FOR EACH ROW
BEGIN
    IF :NEW.log_id IS NULL THEN
        :NEW.log_id := seq_activity_log.NEXTVAL;
    END IF;
END;
/

-- test by inserting a new record without a primary key
INSERT INTO ACTIVITY_LOG (action_name, action_date) VALUES ('Logging system initialization', SYSDATE);

SELECT * FROM ACTIVITY_LOG;


-- (1b) 1 arbitrary trigger other than a primary key trigger;
-- Using a trigger with an exception (RAISE_APPLICATION_ERROR) to enforce a business rule

-- Trigger that validates dates (the rental end date must not be earlier than the start date)
CREATE OR REPLACE TRIGGER trg_check_rental_dates
BEFORE INSERT OR UPDATE ON RENTALS
FOR EACH ROW
BEGIN
    IF :NEW.end_date < :NEW.start_date THEN
        -- Raise an error if the user tries to insert an invalid date
        RAISE_APPLICATION_ERROR(-20001, 'Rental end date cannot be earlier than the rental start date.');
    END IF;
END;
/

-- test the trigger with an invalid date (should throw an error)
INSERT INTO RENTALS (rental_id, start_date, end_date, total_price, status, customer_id, item_id)
VALUES (99, SYSDATE, SYSDATE - 1, 50, 'active', 1, 1);

INSERT INTO RENTALS (rental_id, start_date, end_date, total_price, status, customer_id, item_id)
VALUES (99, SYSDATE, SYSDATE + 3, 50, 'active', 1, 1);

SELECT * FROM RENTALS WHERE rental_id = 99;
