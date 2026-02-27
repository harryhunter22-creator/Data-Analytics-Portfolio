USE my_personal_projects;

DROP TABLE IF EXISTS Sales;

CREATE TABLE Sales (
    Transaction_ID VARCHAR(20) PRIMARY KEY,
    Date DATE,
    Region VARCHAR(50),
    Sales_Rep VARCHAR(50),
    Product_Code VARCHAR(50),
    Units_Sold INT,
    Unit_Price INT,
    Month_Name VARCHAR(20),
    Month INT,
    Year INT,
    Calculated_Revenue INT
);



