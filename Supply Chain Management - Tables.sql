create database supply_chain_management ; 
use supply_chain_management ; 

CREATE TABLE Dim_Warehouse (
    Warehouse_ID varchar(20) PRIMARY KEY,
    Warehouse_City VARCHAR(100),
    Warehouse_Country VARCHAR(100),
    Warehouse_Region VARCHAR(100),
    Capacity_Units INT 
);

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Supply Chain Management/Dim_warehouse.csv'
INTO TABLE Dim_Warehouse
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS; 

SELECT COUNT(*) AS total_rows
FROM Dim_Warehouse;


CREATE TABLE Dim_Supplier (
    Supplier_ID varchar(20) PRIMARY KEY,
    Supplier_Name VARCHAR(150) ,
    Supplier_Country VARCHAR(100) ,
    Supplier_City VARCHAR(100),
    Supplier_Tier VARCHAR(50),
    Reliability_Score float
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Supply Chain Management/Dim_supplier.csv'
INTO TABLE Dim_Supplier
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS; 

SELECT COUNT(*) AS total_rows
FROM Dim_Supplier;


CREATE TABLE Dim_Customer (
    Customer_ID VARCHAR(20) PRIMARY KEY,
    Customer_Region VARCHAR(100),
    Customer_Country VARCHAR(100),
    Customer_City VARCHAR(100),
    Customer_Segment VARCHAR(50)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Supply Chain Management/Dim_customer.csv'
INTO TABLE Dim_Customer
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS ;

SELECT COUNT(*) AS total_rows
FROM Dim_Customer;

CREATE TABLE Dim_product (
    Product_ID VARCHAR(20) PRIMARY KEY,
    Product_Name VARCHAR(150),
    Category VARCHAR(100),
    Sub_Category VARCHAR(100),
    Unit_Cost DECIMAL(10,2),
    Unit_Price DECIMAL(10,2),
    Primary_Supplier_ID VARCHAR(20)
); 

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Supply Chain Management/Dim_product.csv'
INTO TABLE Dim_product
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS ;

SELECT COUNT(*) AS total_rows
FROM Dim_product ;



CREATE TABLE Fact_orders (
    Order_ID VARCHAR(30) PRIMARY KEY,
    Customer_ID VARCHAR(20) ,
    Product_ID VARCHAR(20) ,
    Supplier_ID VARCHAR(20),
    Warehouse_ID VARCHAR(20),
    Order_Date DATE,
    Ship_Date DATE,
    Promised_Delivery_Date DATE,
    Actual_Delivery_Date DATE,
    Ship_Mode VARCHAR(50),
    Carrier VARCHAR(100),
    Order_Quantity INT,
    Shipped_Quantity INT,
    Unit_Price float,
    Unit_Cost float,
    Revenue float,
    COGS float,
    Shipping_Cost DECIMAL(10,2),
    Processing_Days INT,
    Transit_Days INT,
    Delay_Days INT,
    Delivery_Status VARCHAR(50),
    Fill_Rate_Pct float,
    
	FOREIGN KEY (Customer_ID) REFERENCES Dim_Customer(Customer_ID),
    FOREIGN KEY (Product_ID) REFERENCES Dim_Product(Product_ID),
    FOREIGN KEY (Supplier_ID) REFERENCES Dim_Supplier(Supplier_ID),
    FOREIGN KEY (Warehouse_ID) REFERENCES Dim_Warehouse(Warehouse_ID)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Supply Chain Management/Fact_orders.csv'
INTO TABLE Fact_orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS ;

SELECT COUNT(*) AS total_rows
FROM Fact_orders ;

CREATE TABLE Fact_Inventory (
    Product_ID VARCHAR(20)  ,
    Warehouse_ID VARCHAR(20)  ,
    Snapshot_Date DATE  ,
    Stock_On_Hand INT,
    Reorder_Level INT,
    Safety_Stock INT,
    Units_Received INT,
    Units_Shipped INT,
    Days_Of_Supply float,
    Stockout_Flag int,
    PRIMARY KEY (Product_ID, Warehouse_ID, Snapshot_Date),
	FOREIGN KEY (Product_ID) REFERENCES Dim_Product(Product_ID),
    FOREIGN KEY (Warehouse_ID) REFERENCES Dim_Warehouse(Warehouse_ID)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Supply Chain Management/Fact_Inventory.csv'
INTO TABLE Fact_Inventory
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS ;

SELECT COUNT(*) AS total_rows
FROM Fact_Inventory ;