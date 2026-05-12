DROP TABLE IF EXISTS Pharmacy_Inventory;
DROP PROCEDURE IF EXISTS SeedInventory;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
) ENGINE=InnoDB;

DELIMITER //
CREATE PROCEDURE SeedInventory()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET autocommit = 0;
    
    WHILE i <= 100000 DO
        INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity)
        VALUES (
            CONCAT('Drug_', FLOOR(RAND() * 1000)), 
            CONCAT('BATCH_', i),
            DATE_ADD('2024-01-01', INTERVAL FLOOR(RAND() * 1000) DAY),
            FLOOR(RAND() * 500)
        );
        SET i = i + 1;
    END WHILE;
    
    COMMIT;
    SET autocommit = 1;
END //
DELIMITER ;

CALL SeedInventory();

CREATE INDEX idx_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_date ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Drug_500' AND Expiry_Date < '2025-01-01';

DROP INDEX idx_name ON Pharmacy_Inventory;
DROP INDEX idx_date ON Pharmacy_Inventory;

CREATE INDEX idx_name_date ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Drug_500' AND Expiry_Date < '2025-01-01';

SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name LIKE 'Drug_5%'; 

CREATE FULLTEXT INDEX ft_idx_drug_name ON Pharmacy_Inventory(Drug_Name);

SELECT * FROM Pharmacy_Inventory 
WHERE MATCH(Drug_Name) AGAINST('Drug_500' IN NATURAL LANGUAGE MODE);