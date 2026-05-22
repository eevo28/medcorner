        -- =========================
        -- TABLE: SUPPLIER
        -- =========================
        CREATE TABLE Supplier (
            SupplierID INT IDENTITY(1,1) PRIMARY KEY,
            SupplierName VARCHAR(100) NOT NULL,
            ContactPerson VARCHAR(100) NULL,
            ContactNumber VARCHAR(15) NULL,
            Address TEXT NULL,
            Email VARCHAR(100) NULL
        );

        ALTER TABLE Supplier
        ADD IsActive BIT NOT NULL DEFAULT 1;

        -- =========================
        -- TABLE: PRODUCT
        -- =========================
        CREATE TABLE Product (
            ProductID INT IDENTITY(1,1) PRIMARY KEY,
            GenericName VARCHAR(100) NOT NULL,
            BrandName VARCHAR(100) NOT NULL,
            Category VARCHAR(50) NOT NULL,
            UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
            RequiresPrescription BIT NOT NULL DEFAULT 0,
            StockLevel INT NOT NULL DEFAULT 0,
            ReorderPoint INT NOT NULL CHECK (ReorderPoint >= 0),
            ExpiryDate DATE NOT NULL,
            SupplierID INT NOT NULL,
            CONSTRAINT FK_Product_Supplier
                FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)

        );
        ALTER TABLE Product
        ADD IsActive BIT NOT NULL DEFAULT 1;

        -- =========================
        -- TABLE: EMPLOYEE
        -- =========================
        CREATE TABLE Employee (
            EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
            FullName VARCHAR(100) NOT NULL,
            Role VARCHAR(50) NOT NULL,
            ContactNumber VARCHAR(15) NULL,
            AccessLevel VARCHAR(20) NOT NULL DEFAULT 'STAFF',
            Username VARCHAR(50) NOT NULL,
            [Password] VARCHAR(50) NOT NULL,
        );

        ALTER TABLE Employee
        ADD IsActive BIT NOT NULL DEFAULT 1;

        ALTER TABLE Employee
        ADD CONSTRAINT UQ_Employee_Username UNIQUE (Username);

        -- =========================
        -- TABLE: CUSTOMER
        -- =========================
        CREATE TABLE Customer (
            CustomerID INT IDENTITY(1,1) PRIMARY KEY,
            FullName VARCHAR(100) NOT NULL,
            ContactNumber VARCHAR(15) NULL,
            DateRegistered DATETIME NOT NULL DEFAULT GETDATE(),
            CustomerType VARCHAR(20) NOT NULL DEFAULT 'Regular',
            IDNumber VARCHAR(50) NULL

        );
        ALTER TABLE Customer
        ADD IsActive BIT NOT NULL DEFAULT 1;

        -- =========================
        -- TABLE: TRANSACTION
        -- =========================
        CREATE TABLE [Transaction] (
            TransactionID INT IDENTITY(1,1) PRIMARY KEY,
            TransactionDate DATETIME NOT NULL DEFAULT GETDATE(),
            EmployeeID INT NOT NULL,
            CustomerID INT NULL,
            TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0),
            PaymentMethod VARCHAR(20) NOT NULL,
            DiscountApplied DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (DiscountApplied >= 0),
            VatAmount DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (VatAmount >= 0),

            CONSTRAINT FK_Transaction_Employee
                FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),

            CONSTRAINT FK_Transaction_Customer
                FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
        );

        -- =========================
        -- TABLE: TRANSACTION_DETAIL
        -- =========================
            CREATE TABLE Transaction_Detail (
                DetailID INT IDENTITY(1,1) PRIMARY KEY,
                TransactionID INT NOT NULL,
                ProductID INT NOT NULL,
                Quantity INT NOT NULL CHECK (Quantity > 0),
                UnitPrice DECIMAL(10,2) NOT NULL,
                LineTotal DECIMAL(10,2) NOT NULL,

                CONSTRAINT FK_TransDetail_Transaction
                    FOREIGN KEY (TransactionID) REFERENCES [Transaction](TransactionID),

                CONSTRAINT FK_TransDetail_Product
                    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
        );

    
        -- =========================
        -- TABLE: PURCHASE_ORDER
        -- =========================
        CREATE TABLE Purchase_Order (
            PurchaseOrderID INT IDENTITY(1,1) PRIMARY KEY,
            SupplierID INT NOT NULL,
            OrderDate DATE NOT NULL,
            ReceivedDate DATE NULL,
            Status VARCHAR(20) NOT NULL DEFAULT 'Pending',
            TotalCost DECIMAL(12,2) NULL,

            CONSTRAINT FK_PurchaseOrder_Supplier
                FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
        );

        -- =========================
        -- TABLE: PURCHASE_ORDER_DETAIL
        -- =========================
        CREATE TABLE Purchase_Order_Detail (
            PODetailID INT IDENTITY(1,1) PRIMARY KEY,
            PurchaseOrderID INT NOT NULL,
            ProductID INT NOT NULL,
            QuantityOrdered INT NOT NULL CHECK (QuantityOrdered > 0),
            UnitCost DECIMAL(10,2) NOT NULL CHECK (UnitCost >= 0),
            LineTotal DECIMAL(10,2) NOT NULL,

            CONSTRAINT FK_PO_Detail_PO
                FOREIGN KEY (PurchaseOrderID)
                REFERENCES Purchase_Order(PurchaseOrderID),

            CONSTRAINT FK_PO_Detail_Product
                FOREIGN KEY (ProductID)
                REFERENCES Product(ProductID)
        );

    
    INSERT INTO Supplier (SupplierName, ContactPerson, ContactNumber, Address, Email)
    VALUES
    ('Unilab Philippines', 'Maria Santos', '09171234567', 'Mandaluyong City', 'unilab@gmail.com'),
    ('RiteMed Distributor', 'John Cruz', '09172345678', 'Quezon City', 'ritemed@gmail.com'),
    ('Zuellig Pharma', 'Anna Reyes', '09173456789', 'Pasig City', 'zuellig@gmail.com'),
    ('Pascual Laboratories', 'Pedro Lopez', '09174567890', 'Manila City', 'pascual@gmail.com'),
    ('PharmaLink Supply', 'Liza Gomez', '09175678901', 'Caloocan City', 'pharmalink@gmail.com');


    INSERT INTO Employee (Username, [Password], FullName, Role, ContactNumber, AccessLevel)
    VALUES
    ('admin', 'admin', 'System Administrator', 'Manager', '09000000001', 'MANAGER'),
    ('staff', 'staff', 'Juan Dela Cruz', 'Cashier', '09000000002', 'STAFF');


    INSERT INTO Customer (FullName, ContactNumber, DateRegistered, CustomerType, IDNumber)
    VALUES
    ('Ana Lopez', '09170001111', '2025-01-10 08:15:00', 'Regular', NULL),
    ('Carlos Garcia', '09170002222', '2025-02-15 10:30:00', 'Senior', 'SC-10001'),
    ('Maria Santos', '09170003333', '2025-03-20 14:45:00', 'PWD', 'PWD-20001'),
    ('Jose Reyes', '09170004444', '2025-04-05 09:00:00', 'Regular', NULL),
    ('Liza Cruz', '09170005555', '2025-04-25 16:20:00', 'Senior', 'SC-10002'),
    ('Mark Dizon', '09170006666', '2025-05-01 11:10:00', 'PWD', 'PWD-20002'),
    ('Ramon Diaz', '09170007777', '2025-05-10 18:40:00', 'Regular', NULL);

    INSERT INTO Product
    (GenericName, BrandName, Category, UnitPrice, RequiresPrescription, StockLevel, ReorderPoint, ExpiryDate, SupplierID)
    VALUES
    -- Analgesics
    ('Paracetamol', 'Biogesic', 'Analgesics', 5.50, 0, 100, 20, '2027-12-31', 1),
    ('Mefenamic Acid', 'Ponstan', 'Analgesics', 8.00, 1, 80, 20, '2026-10-10', 1),

    -- Antipyretics
    ('Ibuprofen', 'Advil', 'Antipyretics', 7.50, 0, 90, 20, '2026-11-10', 2),
    ('Aspirin', 'Bayer', 'Antipyretics', 6.00, 0, 70, 15, '2026-09-01', 2),

    -- Antibiotics
    ('Amoxicillin', 'Amoxil', 'Antibiotics', 12.75, 1, 50, 10, '2026-08-01', 3),
    ('Azithromycin', 'Zithromax', 'Antibiotics', 15.00, 1, 40, 10, '2026-12-01', 3),

    -- Antivirals
    ('Acyclovir', 'Zovirax', 'Antivirals', 18.00, 1, 30, 10, '2026-06-01', 3),

    -- Antifungals
    ('Clotrimazole', 'Canesten', 'Antifungals', 9.00, 0, 60, 15, '2027-01-01', 4),

    -- Anti-inflammatory drugs
    ('Diclofenac', 'Voltaren', 'Anti-inflammatory drugs', 10.00, 1, 70, 20, '2026-10-10', 4),

    -- Antihypertensives
    ('Amlodipine', 'Norvasc', 'Antihypertensives', 11.00, 1, 80, 20, '2027-03-01', 5),

    -- Antidiabetics
    ('Metformin', 'Glucophage', 'Antidiabetics', 9.50, 1, 100, 25, '2027-05-01', 5),

    -- Antihistamines
    ('Cetirizine', 'Zyrtec', 'Antihistamines', 6.25, 0, 90, 20, '2027-03-20', 1),

    -- Gastrointestinal drugs
    ('Omeprazole', 'Losec', 'Gastrointestinal drugs', 10.00, 1, 60, 15, '2026-12-01', 2),

    -- Supplements
    ('Vitamin C', 'Cecon', 'Supplement', 4.50, 0, 200, 50, '2028-01-01', 5),
    ('Multivitamins', 'Enervon', 'Supplement', 6.00, 0, 150, 40, '2028-02-01', 5),

    -- Equipment
    ('Digital Thermometer', 'Omron', 'Equipment', 120.00, 0, 30, 10, '2030-01-01', 4),
    ('Nebulizer', 'Omron Neb', 'Equipment', 1500.00, 0, 15, 5, '2030-01-01', 4);


    USE MedCorner_DB;
    GO

    SELECT * FROM Supplier;
    SELECT * FROM Customer;
    SELECT * FROM Product;
    SELECT * FROM Employee;

    SELECT * FROM Transaction_Detail;
    SELECT * FROM [Transaction];
    SELECT * FROM Purchase_Order;

    /*TRUNCATE TABLE Transaction_Detail;

    TRUNCATE TABLE [Transaction]; */

  
    /*DROP TABLE IF EXISTS Transaction_Detail;
    DROP TABLE IF EXISTS [Transaction];
    DROP TABLE IF EXISTS Purchase_Order;
    DROP TABLE IF EXISTS Product;
    DROP TABLE IF EXISTS Customer;
    DROP TABLE IF EXISTS Employee;
    DROP TABLE IF EXISTS Supplier;*/
   


    

INSERT INTO Employee 

    (Username, [Password], FullName, Role, ContactNumber, AccessLevel) 

VALUES 

    ('ebalaswit',  'Manager123',   'Elaine Bernadette Balaswit', 'Manager',         '09171234567', 'MANAGER'), 

    ('jmreyes',    'Staff123',     'Juan Miguel Reyes',          'Regular Staff',   '09182345678', 'STAFF'), 

    ('mcsantos',   'Staff123',     'Maria Clara Santos',         'Regular Staff',   '09193456789', 'STAFF'), 

    ('ajcruz',     'PartTime123',  'Andres Jose Cruz',           'Part-time Staff', '09204567890', 'STAFF'), 

    ('ladelarosa', 'PartTime123',  'Luisa Ana Dela Rosa',        'Part-time Staff', '09215678901', 'STAFF'), 

    ('rnatividad', 'Pharma123',    'Roberto Natividad',          'Pharmacist',      '09226789012', 'MANAGER'); 

GO 


 

INSERT INTO Customer 

  (FullName, ContactNumber, DateRegistered, CustomerType, IDNumber) 

VALUES 

('Remedios Gutierrez','09331234567','2024-01-10','Senior','OSCA-2024-00123'), 

('Alberto Mendoza','09342345678','2024-01-15','Senior','OSCA-2024-00124'), 

('Gloria Pascual','09353456789','2024-02-03','PWD','PWD-2024-NCR-0045'), 

('Fernando Castillo','09364567890','2024-02-20','Senior','OSCA-2024-00125'), 

('Teresita Villanueva',NULL,'2024-03-05','Regular',NULL), 

('Marco dela Cruz','09385678901','2024-03-12','Regular',NULL), 

('Anna Lim','09396789012','2024-04-01','Regular',NULL), 

('Josefina Ramos','09307890123','2024-04-18','Senior','OSCA-2024-00201'), 

('Ricardo Navarro','09318901234','2024-05-06','Regular',NULL), 

('Carla Santiago','09329012345','2024-05-22','PWD','PWD-2024-NCR-0102'), 

('Eduardo Torres','09450123456','2024-06-01','Regular',NULL), 

('Maricel Reyes','09461234567','2024-06-14','Regular',NULL), 

('Danilo Flores','09472345678','2024-07-03','Senior','OSCA-2024-00278'), 

('Patricia Aguilar',NULL,'2024-07-19','Regular',NULL), 

('Ronaldo Bautista','09493456789','2024-08-07','Regular',NULL), 

('Estrella Herrera','09504567890','2024-08-25','Senior','OSCA-2024-00310'), 

('Vincent Aquino','09515678901','2024-09-10','Regular',NULL), 

('Imelda Soriano','09526789012','2024-09-28','PWD','PWD-2024-NCR-0215'), 

('Cesar Maglaya','09537890123','2024-10-15','Regular',NULL), 

('Luzviminda Ocampo','09548901234','2024-10-30','Senior','OSCA-2024-00389'), 

('Ramon de Guzman','09559012345','2024-11-08','Regular',NULL), 

('Fe Cristobal','09560123456','2024-11-22','Regular',NULL); 
