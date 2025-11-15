-- Drop tables if they exist
DROP TABLE IF EXISTS Car_Preferences;
DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Rental_Contracts;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Cars;
DROP TABLE IF EXISTS Branches;
DROP TABLE IF EXISTS Customers;


CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(25) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255) NOT NULL,
    birth_date DATE NOT NULL
);

CREATE TABLE Branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(25) NOT NULL,
	email VARCHAR(100) NOT NULL
);

CREATE TABLE Cars (
    car_id SERIAL PRIMARY KEY,
    registration_number VARCHAR(25) UNIQUE NOT NULL,
	brand VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    category INT,
    current_status VARCHAR(20) 
		CHECK (current_status IN ('available', 'rented', 'maintenance', 'N/A')) 
		DEFAULT 'N/A',
    branch_id INT REFERENCES Branches(branch_id)
);

CREATE TABLE Employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(25) NOT NULL,
	email VARCHAR(100) UNIQUE,
    branch_id INT NOT NULL REFERENCES Branches(branch_id),
    manager_id INT REFERENCES Employees(employee_id)
);

CREATE TABLE Rental_Contracts (
    rental_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES Customers(customer_id),
    car_id INT NOT NULL REFERENCES Cars(car_id),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_payment DECIMAL(10, 2) NOT NULL,
    employee_id INT NOT NULL REFERENCES Employees(employee_id)
);

CREATE TABLE Payments (
    payment_id SERIAL PRIMARY KEY,
    rental_id INT NOT NULL REFERENCES Rental_Contracts(rental_id),
    amount_paid DECIMAL(10, 2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(100) NOT NULL
);

-- (Many-to-Many)
CREATE TABLE Car_Preferences (
    customer_id INT NOT NULL REFERENCES Customers(customer_id),
    car_id INT NOT NULL REFERENCES Cars(car_id),
	PRIMARY KEY (customer_id, car_id)
);