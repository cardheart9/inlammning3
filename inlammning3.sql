-- tar bort db om den finns redan
DROP DATABASE IF EXISTS gym;

-- skapar databasen
CREATE DATABASE gym;

-- använder databasen
USE gym;

-- skapar medlemmar tabellen
CREATE TABLE Medlemmar (
MedlemID INT AUTO_INCREMENT PRIMARY KEY,  -- unikt nummer, räknas upp automatiskt
Namn VARCHAR(100) NOT NULL,  -- not null = får inte vara tomt
Epost VARCHAR(100) NOT NULL
);

-- skapar pass tabellen (t.ex. yoga, spinning)
CREATE TABLE Pass (
PassID INT AUTO_INCREMENT PRIMARY KEY,  -- unikt nummer
Namn VARCHAR(100) NOT NULL,  -- passets namn
Pris DECIMAL(10,2) NOT NULL  -- priset, får inte vara tomt
);

-- skapar bokningar tabellen
CREATE TABLE Bokningar (
BokningID INT AUTO_INCREMENT PRIMARY KEY,  -- unikt nummer
MedlemID INT NOT NULL,  -- vilken medlem som bokat
PassID INT NOT NULL,  -- vilket pass som är bokat
Datum DATE NOT NULL CHECK (Datum >= '2026-01-01'),  -- check = regel, datumet måste vara 2026 eller senare
Status VARCHAR(20) DEFAULT 'bokad',  -- default = om vi inte skriver nåt blir det 'bokad'
FOREIGN KEY (MedlemID) REFERENCES Medlemmar(MedlemID),  -- foreign key = medlemmen måste finnas i Medlemmar
FOREIGN KEY (PassID) REFERENCES Pass(PassID)  -- foreign key = passet måste finnas i Pass
);

-- loggtabell, en rad här = en bekräftelse (simulerad)
CREATE TABLE bokning_logg (
LoggID INT AUTO_INCREMENT PRIMARY KEY,  -- unikt nummer
BokningID INT  -- vilken bokning som bekräftades
);

-- trigger = körs automatiskt, NEW = den nya raden som lades till
CREATE TRIGGER efter_ny_bokning  -- namn på triggern
AFTER INSERT ON Bokningar  -- när en ny bokning läggs till
FOR EACH ROW INSERT INTO bokning_logg (BokningID) VALUES (NEW.BokningID);  -- sparar bokningens id i loggen

-- testdata
INSERT INTO Medlemmar (Namn, Epost)  -- lägger till medlemmar
	VALUES
		  ("charlie", "charlie22@gmail.com"),
          ("kalle", "kalle22@gmail.com"),
          ("yasmin", "yasmin22@gmail.com");

INSERT INTO Pass (Namn, Pris)  -- lägger till pass
	VALUES
		  ("yoga", 100),
          ("spinning", 120),
          ("styrka", 150);

INSERT INTO Bokningar (MedlemID, PassID, Datum)  -- status skrivs inte, då blir den 'bokad' (default)
	VALUES
		  (1, 1, '2026-02-01'),  -- charlie bokar yoga
          (1, 2, '2026-02-03'),  -- charlie bokar spinning
          (2, 2, '2026-02-03'),  -- kalle bokar spinning
          (3, 3, '2026-02-05');  -- yasmin bokar styrka

SELECT * FROM Bokningar;  -- visar bokningarna, status ska vara 'bokad'
SELECT * FROM bokning_logg;  -- visar loggen, triggern ska ha skapat 4 rader

-- fråga 1: antal bokningar per medlem
SELECT Medlemmar.Namn, COUNT(*)  -- count(*) = räknar rader
FROM Medlemmar
INNER JOIN Bokningar ON Medlemmar.MedlemID = Bokningar.MedlemID  -- inner join = kopplar ihop medlem med deras bokningar
GROUP BY Medlemmar.MedlemID, Medlemmar.Namn;  -- group by = en grupp per medlem

-- fråga 2: antal bokningar per pass
SELECT Pass.Namn, COUNT(*)  -- räknar rader
FROM Pass
INNER JOIN Bokningar ON Pass.PassID = Bokningar.PassID  -- kopplar ihop pass med bokningarna
GROUP BY Pass.PassID, Pass.Namn;  -- group by = en grupp per pass
