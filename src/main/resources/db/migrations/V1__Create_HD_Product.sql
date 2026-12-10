CREATE TABLE Product (
    Product_ID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Product_Name VARCHAR(100) NOT NULL,
    Product_Description VARCHAR(500) NOT NULL,
    Product_Color VARCHAR(50) NOT NULL,
    Product_Size VARCHAR(30) NOT NULL,
    Product_Price decimal(10,2) NOT NULL
);