


-- Q1
CREATE TABLE Employees (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    age NUMBER,
    CONSTRAINT chk_age CHECK (age >= 18)
);

--------------------------------------------------

-- Q2
ALTER TABLE Staff
ADD CONSTRAINT chk_salary
CHECK (salary BETWEEN 3000 AND 10000);

--------------------------------------------------

-- Q3
ALTER TABLE Products
ADD CONSTRAINT chk_price
CHECK (price > 0);

--------------------------------------------------

-- Q4
CREATE TABLE Students (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    grade CHAR(1),
    CONSTRAINT chk_grade
    CHECK (grade IN ('A', 'B', 'C', 'D', 'E', 'F'))
);

-------------------------------------------------------------------------



-- Q1
ALTER TABLE Customers
MODIFY email NOT NULL;

--------------------------------------------------

-- Q2
ALTER TABLE Users
ADD CONSTRAINT uk_username UNIQUE (username);

--------------------------------------------------

-- Q3
ALTER TABLE Orders
ADD CONSTRAINT fk_order_customer
FOREIGN KEY (customer_id)
REFERENCES Customers(id);

--------------------------------------------------

-- Q4
ALTER TABLE Accounts
ADD CONSTRAINT chk_balance
CHECK (balance >= 0);

--------------------------------------------------

-- Q5
ALTER TABLE Departments
ADD CONSTRAINT pk_department
PRIMARY KEY (dept_id);

-----------------------------------------------------------------------------------



-- Q1
ALTER TABLE Employees
DROP CONSTRAINT chk_age;

--------------------------------------------------

-- Q2
ALTER TABLE Users
DROP CONSTRAINT uk_username;

--------------------------------------------------

-- Q3
ALTER TABLE Products
DROP PRIMARY KEY;

--------------------------------------------------

-- Q4
ALTER TABLE Orders
DROP CONSTRAINT fk_order_customer;

--------------------------------------------------

-- Q5
ALTER TABLE Contacts
MODIFY phone NULL;

----------------------------------------------------------------------


-- Q1
ALTER TABLE Students
RENAME CONSTRAINT chk_grade TO check_min_grade;

--------------------------------------------------

-- Q2
ALTER TABLE Employees
RENAME CONSTRAINT fk_emp_dept TO fk_employee_department;

--------------------------------------------------

-- Q3
ALTER TABLE Users
RENAME CONSTRAINT old_pk_name TO pk_users_id;

--------------------------------------------------

-- Q4
ALTER TABLE Users
RENAME CONSTRAINT uk_username TO uk_user_name;

--------------------------------------------------

-- Q5 ORACLE
ALTER TABLE Students
RENAME CONSTRAINT check_min_grade TO chk_student_grade;

----------------------------------------------------------------------------------



-- Q1
ALTER TABLE Orders
DISABLE CONSTRAINT fk_customer_order;

--------------------------------------------------

-- Q2
BEGIN
    FOR c IN (
        SELECT constraint_name
        FROM user_constraints
        WHERE table_name = 'PRODUCTS'
    )
    LOOP
        EXECUTE IMMEDIATE
        'ALTER TABLE Products DISABLE CONSTRAINT ' || c.constraint_name;
    END LOOP;
END;
/

--------------------------------------------------

-- Q3
ALTER TABLE Accounts
DISABLE CONSTRAINT chk_balance;

--------------------------------------------------

-- Q4
ALTER TABLE Departments
DISABLE PRIMARY KEY;

--------------------------------------------------

-- Q5
BEGIN
    FOR c IN (
        SELECT constraint_name
        FROM user_constraints
        WHERE table_name = 'PRODUCTS'
    )
    LOOP
        EXECUTE IMMEDIATE
        'ALTER TABLE Products DISABLE CONSTRAINT ' || c.constraint_name;
    END LOOP;
END;
/

--------------------------------------------------------------------------------



-- Q1
ALTER TABLE Orders
ENABLE CONSTRAINT fk_customer_order;

--------------------------------------------------

-- Q2
BEGIN
    FOR c IN (
        SELECT constraint_name
        FROM user_constraints
        WHERE table_name = 'PRODUCTS'
        AND status = 'DISABLED'
    )
    LOOP
        EXECUTE IMMEDIATE
        'ALTER TABLE Products ENABLE CONSTRAINT ' || c.constraint_name;
    END LOOP;
END;
/

--------------------------------------------------

-- Q3
ALTER TABLE Staff
ENABLE CONSTRAINT chk_salary;

--------------------------------------------------

-- Q4
ALTER TABLE Departments
ENABLE PRIMARY KEY;

--------------------------------------------------

-- Q5
BEGIN
    FOR c IN (
        SELECT constraint_name
        FROM user_constraints
        WHERE table_name = 'ORDERS'
        AND constraint_name = 'FK_CUSTOMER_ORDER'
        AND status = 'DISABLED'
    )
    LOOP
        EXECUTE IMMEDIATE
        'ALTER TABLE Orders ENABLE CONSTRAINT ' || c.constraint_name;
    END LOOP;
END;
/
