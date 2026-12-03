-- dac1, david cranston 

DROP TABLE IF EXISTS Purchase_Item;
DROP TABLE IF EXISTS Purchase;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Book_Narrator;
DROP TABLE IF EXISTS Book_Author;
DROP TABLE IF EXISTS Audio_Book;
DROP TABLE IF EXISTS E_Book;
DROP TABLE IF EXISTS Print_Book;
DROP TABLE IF EXISTS Book_Product;
DROP TABLE IF EXISTS Book;
DROP TABLE IF EXISTS Author_Narrator;

--create tables 

CREATE TABLE Author_Narrator (
    Author_Narrator_ID VARCHAR(10) PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Email_Address VARCHAR(100) NOT NULL UNIQUE,
    Phone_Number VARCHAR(30),
    Bio TEXT,
    Agent_Name VARCHAR(100),
    Agent_Number VARCHAR(30)
);

CREATE TABLE Book (
    Book_ID VARCHAR(10) PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    Publisher VARCHAR(100) NOT NULL,
    Genre VARCHAR(50),
    Category VARCHAR(50),
    Synopsis TEXT,
    Edition VARCHAR(50),
    Chapters INTEGER,
    Rating NUMERIC(2,1) CHECK (Rating BETWEEN 0 AND 5)
);

CREATE TABLE Book_Product (
    Book_Product_ID VARCHAR(10) PRIMARY KEY,
    Book_ID VARCHAR(10) NOT NULL,
    ISBN_13 VARCHAR(20) NOT NULL,
    Publication_Date DATE NOT NULL,
    Product_Description TEXT,
    Language VARCHAR(50) NOT NULL,
    Pages INTEGER NOT NULL,
    Price NUMERIC(8,2) NOT NULL,
    Book_Format VARCHAR(50),
    FOREIGN KEY (Book_ID) REFERENCES Book (Book_ID)
);

CREATE TABLE Print_Book (
    Book_Product_ID VARCHAR(10) PRIMARY KEY,
    Print_Format_Type VARCHAR(100) NOT NULL,
    Dimensions VARCHAR(100),
    Weight NUMERIC(8,2) CHECK (Weight > 0),
    Stock_Quantity INTEGER NOT NULL CHECK (Stock_Quantity > 0),
    FOREIGN KEY (Book_Product_ID) REFERENCES Book_Product (Book_Product_ID)
);

CREATE TABLE E_Book (
    Book_Product_ID VARCHAR(10) PRIMARY KEY,
    File_Size BIGINT NOT NULL,
    Url_Location VARCHAR(255) NOT NULL,
    Screen_Reader_Support BOOLEAN,
    Reading_Support BOOLEAN,
    FOREIGN KEY (Book_Product_ID) REFERENCES Book_Product (Book_Product_ID)
);

CREATE TABLE Audio_Book (
    Book_Product_ID VARCHAR(10) PRIMARY KEY,
    Listening_Duration INTEGER NOT NULL,
    File_Size BIGINT NOT NULL,
    Url_Location VARCHAR(255) NOT NULL,
    Version_Type VARCHAR(50),
    FOREIGN KEY (Book_Product_ID) REFERENCES Book_Product (Book_Product_ID)
);

CREATE TABLE Book_Author (
    Author_Narrator_ID VARCHAR(10),
    Book_ID VARCHAR(10),
    Advance_Fee NUMERIC(10,2) CHECK (Advance_Fee >= 0),
    Royalty_Rate NUMERIC(5,2) NOT NULL CHECK (Royalty_Rate BETWEEN 0 AND 100),
    PRIMARY KEY (Author_Narrator_ID, Book_ID),
    FOREIGN KEY (Author_Narrator_ID) REFERENCES Author_Narrator (Author_Narrator_ID),
    FOREIGN KEY (Book_ID) REFERENCES Book (Book_ID)
);

CREATE TABLE Book_Narrator (
    Author_Narrator_ID VARCHAR(10),
    Book_Product_ID VARCHAR(10),
    Hourly_Rate NUMERIC(8,2) NOT NULL CHECK (Hourly_Rate > 0),
    PRIMARY KEY (Author_Narrator_ID, Book_Product_ID),
    FOREIGN KEY (Author_Narrator_ID) REFERENCES Author_Narrator (Author_Narrator_ID),
    FOREIGN KEY (Book_Product_ID) REFERENCES Audio_Book (Book_Product_ID)
);

CREATE TABLE Customer (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Email_Address VARCHAR(100) NOT NULL UNIQUE,
    Phone_Number VARCHAR(30)
);

CREATE TABLE Purchase (
    Purchase_No INTEGER PRIMARY KEY,
    Customer_ID VARCHAR(10) NOT NULL,
    Purchase_Date DATE NOT NULL DEFAULT CURRENT_DATE,
    FOREIGN KEY (Customer_ID) REFERENCES Customer (Customer_ID)
);

CREATE TABLE Purchase_Item (
    Purchase_No INTEGER,
    Book_Product_ID VARCHAR(10),
    Price_Paid NUMERIC(8,2) NOT NULL CHECK (Price_Paid > 0),
    Quantity INTEGER NOT NULL CHECK (Quantity >= 0),
    PRIMARY KEY (Purchase_No, Book_Product_ID),
    FOREIGN KEY (Purchase_No) REFERENCES Purchase (Purchase_No),
    FOREIGN KEY (Book_Product_ID) REFERENCES Book_Product (Book_Product_ID)
);

--fill tables

INSERT INTO Author_Narrator (Author_Narrator_ID, Full_Name, Email_Address, Phone_Number, Agent_Name, Agent_Number, Bio)
VALUES
    ('AN00201', 'Marmaduke Jame', 'mj@email.com', '+447886254971', 'Clem Creosote', '01228-549-354', 'A retired teacher from Nether Wallop.'),
    ('AN00043', 'Oli Vershon', 'o.vershon@outlook.com', NULL, NULL, NULL, NULL),
    ('AN00912', 'Ann Over', 'annover@hotmail.co.uk', '07557 712 754', 'Clem Creosote', '01228-549-354', 'Winner of the Northlight Emerging Writer Award.'),
    ('AN00612', 'Karin Malik', 'malik@outlook.com', '0777342182', 'Betty Reads', '08661483901', NULL),
    ('AN00037', 'Yasim Welp', 'welp654@outlook.com', NULL, NULL, NULL, NULL),
    ('AN00038', 'Fara Way', 'f.way@gmail.com', '+338763460888 extension 4', 'Betty Reads', '08661483901', NULL);

INSERT INTO Book (Book_ID, Title, Publisher, Genre, Category, Synopsis, Edition, Chapters, Rating)
VALUES
    ('BK0006', 'Solitary Passage', 'Mistvale', 'Humor', 'Religious Text', 'An exiled Cartographer is drawn into a storm.', NULL, 30, 3.6),
    ('BK00341', 'Port Ilyra', 'Larksur', 'Mystery', 'Graphic Novel', 'A town has buried a secret for decades.', '5th Edition', 15, 4.7),
    ('BK00209', 'Quarry, Reccurence', 'Mistvale', 'Mystery', 'Humor', 'A healer is drawn into a storm.', '2nd Edition', NULL, NULL);

INSERT INTO Customer (Customer_ID, Full_Name, Email_Address, Phone_Number)
VALUES
    ('C00043', 'Crucial Li', 'cl21@example.com', '+44-076-831-2247'),
    ('C00620', 'Jose Garcia', 'jose444@email.com', NULL);

INSERT INTO Book_Product (Book_Product_ID, Book_ID, ISBN_13, Publication_Date, Product_Description, Language, Pages, Price, Book_Format)
VALUES
    ('P-00044', 'BK0006', '979-2-839-99219-9', '2021-06-01', NULL, 'English', 236, 21.33, NULL),
    ('P-00045', 'BK0006', '979-2-839-59123-9', '2021-06-01', NULL, 'English', 236, 12.99, NULL),
    ('P-00046', 'BK0006', '979-2-839-77934-9', '2021-10-12', NULL, 'English', 236, 21.33, NULL),
    ('P-00233', 'BK00341', '979-0-649-85601-7', '2016-02-09', 'Signed', 'English', 235, 22.00, 'Standard'),
    ('P-00234', 'BK00341', '979-0-649-85634-7', '2016-02-16', NULL, 'English', 235, 22.00, 'Standard'),
    ('P-00769', 'BK00341', '979-0-649-85699-7', '2016-02-16', NULL, 'English', 235, 22.00, 'Standard'),
    ('P-00131', 'BK00209', '979-2-308-48100-1', '2026-10-09', 'No Description', 'Arabic', 407, 19.22, 'Standard'),
    ('P-00132', 'BK00209', '979-2-308-48101-1', '2026-10-09', 'No Description', 'Arabic', 407, 8.00, NULL);

INSERT INTO Print_Book (Book_Product_ID, Print_Format_Type, Dimensions, Weight, Stock_Quantity)
VALUES
    ('P-00044', 'Hardcover', '6.4x9.3x0.9 in', 1339, 313),
    ('P-00233', 'Hardcover', '6.1x9.0x0.9 in', 873, 523),
    ('P-00131', 'Paperback', '4.3x7.2x0.5 in', 471, 3);

INSERT INTO E_Book (Book_Product_ID, File_Size, Url_Location, Screen_Reader_Support, Reading_Support)
VALUES
    ('P-00045', 1800000, 'https://narrativenexus.com/ebooks/P-00045.epub', 'yes', 'no'),
    ('P-00132', 900000, 'https://narrativenexus.com/ebooks/P-00132.epub', NULL, NULL),
    ('P-00769', 2200000, 'https://narrativenexus.com/ebooks/P-00769.epub', 'yes', 'yes');

INSERT INTO Audio_Book (Book_Product_ID, Listening_Duration, File_Size, Url_Location, Version_Type)
VALUES
    ('P-00046', 24000, 7800000, 'https://narrativenexus.com/audio/P-00044.mp3', 'unabridged'),
    ('P-00234', 30000, 8400000, 'https://narrativenexus.com/audio/P-00133.mp3', 'abridged'),
    ('P-00132', 33000, 9250000, 'https://narrativenexus.com/audio/P-00132.mp3', NULL);

INSERT INTO Book_Author (Author_Narrator_ID, Book_ID, Advance_Fee, Royalty_Rate)
VALUES
    ('AN00912', 'BK00209', 0, 15),
    ('AN00201', 'BK0006', 7000, 40),
    ('AN00043', 'BK00209', 0, 15),
    ('AN00043', 'BK00341', 2000, 22);

INSERT INTO Book_Narrator (Author_Narrator_ID, Book_Product_ID, Hourly_Rate)
VALUES
    ('AN00612', 'P-00046', 70.00),
    ('AN00037', 'P-00234', 60.00),
    ('AN00038', 'P-00234', 40.00),
    ('AN00037', 'P-00132', 60.00);

INSERT INTO Purchase (Purchase_No, Customer_ID, Purchase_Date)
VALUES
    (25001, 'C00043', '2026-11-02'),
    (25002, 'C00043', '2026-11-03'),
    (25003, 'C00620', '2026-11-03');

INSERT INTO Purchase_Item (Purchase_No, Book_Product_ID, Price_Paid, Quantity)
VALUES
    (25001, 'P-00044', 21.33, 1),
    (25001, 'P-00233', 18.00, 2),
    (25002, 'P-00131', 19.22, 1),
    (25003, 'P-00233', 22.00, 1);


--3a

SELECT bp.ISBN_13, bp.Publication_Date, bp.Price, pb.Dimensions, pb.Weight 
FROM Book_Product bp JOIN Print_Book pb ON bp.Book_Product_ID = pb.Book_Product_ID
WHERE bp.Price >= 20.00;

--3b 

SELECT COUNT(*) AS NumBooks, SUM(File_size) AS SumFile
FROM E_Book
WHERE Screen_Reader_Support = TRUE;

--3c

SELECT cu.Full_Name, cu.Email_Address, cu.Phone_Number,
       COALESCE(SUM(pi.Quantity), 0) AS Total_Items
FROM Customer cu
LEFT JOIN Purchase pu ON cu.Customer_ID = pu.Customer_ID
LEFT JOIN Purchase_Item pi ON pu.Purchase_No = pi.Purchase_No
GROUP BY cu.Customer_ID;

-- 3d 

SELECT cu.Full_Name, bo.Title, bp.Price, pi.Price_Paid,
       bp.Price - pi.Price_Paid AS Difference
FROM Purchase_Item pi
JOIN Book_Product bp ON pi.Book_Product_ID = bp.Book_Product_ID
JOIN Purchase pu ON pi.Purchase_No = pu.Purchase_No
JOIN Customer cu ON pu.Customer_ID = cu.Customer_ID
JOIN Book bo ON bp.Book_ID = bo.Book_ID;

--3e 

SELECT bo.Title,
       ab.Version_Type,
       nar.Full_Name AS Narrator_Name,
       bn.Hourly_Rate,
       aut.Full_Name AS Author_Name,
       ba.Advance_Fee,
       ba.Royalty_Rate
FROM Audio_Book ab
JOIN Book_Product bp ON ab.Book_Product_ID = bp.Book_Product_ID
JOIN Book bo ON bp.Book_ID = bo.Book_ID
JOIN Book_Narrator bn ON ab.Book_Product_ID = bn.Book_Product_ID
JOIN Author_Narrator nar ON bn.Author_Narrator_ID = nar.Author_Narrator_ID
JOIN Book_Author ba ON bo.Book_ID = ba.Book_ID
JOIN Author_Narrator aut ON ba.Author_Narrator_ID = aut.Author_Narrator_ID
WHERE ab.Version_Type IS NOT NULL;

