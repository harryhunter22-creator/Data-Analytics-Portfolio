USE my_personal_projects;

SET SQL_SAFE_UPDATES = 0;

UPDATE dirty_real_estate
SET Agent_Name = TRIM(LOWER(Agent_Name));

UPDATE dirty_real_estate
SET Property_Type = TRIM(UPPER(Property_Type));

UPDATE dirty_real_estate
SET Property_Type = NULL
WHERE Property_Type= '';


UPDATE dirty_real_estate
SET City = 'New York'
WHERE City IN ('NY', 'N.Y.', 'new york');

UPDATE dirty_real_estate
SET Sale_Price = TRIM(REPLACE(Sale_Price, '$', ''));

UPDATE dirty_real_estate
SET Sale_Price = NULL
WHERE Sale_Price = '';

ALTER TABLE dirty_real_estate
MODIFY COLUMN Sale_Price INT;

SELECT * FROM dirty_real_estate;

SELECT 
    AVG(Sale_Price) AS Average_Home_Price,
    MAX(Sale_Price) AS Most_Expensive_Home
FROM dirty_real_estate;