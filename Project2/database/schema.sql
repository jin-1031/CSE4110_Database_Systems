CREATE DATABASE IF NOT EXISTS automobile_company CHARACTER SET utf8mb4;
USE automobile_company;

CREATE TABLE brand (
    brand_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE model (
    model_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    year INT NOT NULL,
    base_price DECIMAL(12, 2) NOT NULL,
    body_style VARCHAR(30) NOT NULL,
    brand_id INT NOT NULL,
    FOREIGN KEY (brand_id) REFERENCES brand(brand_id)
) ENGINE=InnoDB;

CREATE TABLE manufacturing_plant (
    plant_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    location VARCHAR(100) NOT NULL,
    plant_type VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE vehicle (
    VIN VARCHAR(17) PRIMARY KEY,
    manufacturing_date DATE NOT NULL,
    current_status VARCHAR(20) NOT NULL,
    color VARCHAR(20) NOT NULL,
    engine_type VARCHAR(20) NOT NULL,
    transmission_type VARCHAR(20) NOT NULL,
    model_id INT NOT NULL,
    plant_id INT NOT NULL,
    FOREIGN KEY (model_id) REFERENCES model(model_id),
    FOREIGN KEY (plant_id) REFERENCES manufacturing_plant(plant_id)
) ENGINE=InnoDB;

CREATE TABLE supplier_plant (
    supplier_plant_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    location VARCHAR(100) NOT NULL,
    contact_information VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE supplier_part (
    supplier_part_id INT PRIMARY KEY,
    part_type VARCHAR(50) NOT NULL,
    production_date DATE NOT NULL,
    supplier_plant_id INT NOT NULL,
    FOREIGN KEY (supplier_plant_id) REFERENCES supplier_plant(supplier_plant_id)
) ENGINE=InnoDB;

CREATE TABLE install (
    supplier_part_id INT PRIMARY KEY,
    VIN VARCHAR(17) NOT NULL,
    FOREIGN KEY (supplier_part_id) REFERENCES supplier_part(supplier_part_id),
    FOREIGN KEY (VIN) REFERENCES vehicle(VIN)
) ENGINE=InnoDB;

CREATE TABLE dealer (
    dealer_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    address VARCHAR(100) NOT NULL,
    contact_information VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE inventory (
    VIN VARCHAR(17) PRIMARY KEY,
    dealer_id INT NOT NULL,
    arrival_date DATE NOT NULL,
    FOREIGN KEY (VIN) REFERENCES vehicle(VIN),
    FOREIGN KEY (dealer_id) REFERENCES dealer(dealer_id)
) ENGINE=InnoDB;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    address VARCHAR(100) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    annual_income DECIMAL(12, 2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE sales_transaction (
    sales_id INT PRIMARY KEY,
    date DATE NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    sale_price DECIMAL(12, 2) NOT NULL,
    customer_id INT NOT NULL,
    dealer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (dealer_id) REFERENCES dealer(dealer_id)
) ENGINE=InnoDB;

CREATE TABLE involves (
    VIN VARCHAR(17) PRIMARY KEY,
    sales_id INT NOT NULL UNIQUE,
    FOREIGN KEY (VIN) REFERENCES vehicle(VIN),
    FOREIGN KEY (sales_id) REFERENCES sales_transaction(sales_id)
) ENGINE=InnoDB;
