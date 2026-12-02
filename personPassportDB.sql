-- example: opposite foreign key
USE PersonPassportDB;
GO

CREATE TABLE Person (
    personID   INT PRIMARY KEY IDENTITY(1, 1),
    personName VARCHAR(100) NOT NULL,
    personDOB  DATE NOT NULL
);

INSERT INTO Person (personName, personDOB)
VALUES
    ('Ali Raza','1998-05-14'),
    ('Ayesha Khan','2000-11-22'),
    ('Bilal Ahmed','1996-08-03'),
    ('Sara Malik','1999-02-19'),
    ('Usman Tariq','1995-07-27'),
    ('Hina Siddiqui','2001-09-10');

CREATE TABLE Passport (
    passportID INT PRIMARY KEY IDENTITY(1001, 1),
    personNumber VARCHAR(50) NOT NULL UNIQUE,
    issueDate DATE NOT NULL,
    expireDate DATE NOT NULL,
    personID INT NOT NULL UNIQUE,
    CONSTRAINT bondPerson
    FOREIGN KEY (personID)
    REFERENCES Person (personID)
);

INSERT INTO Passport (personNumber, issueDate, expireDate, personID)
VALUES
    ('PK8849201', '2023-01-10', '2033-01-10', 1),
    ('PK5510293', '2024-03-15', '2034-03-15', 2),
    ('PK3390124', '2022-06-20', '2032-06-20', 3),
    ('PK7721908', '2023-09-05', '2033-09-05', 4);


SELECT * FROM Person;
SELECT * FROM Passport;

SELECT
    p.personID, p.personName, p.personDOB, ps.passportID, ps.personNumber, ps.issueDate, ps.expireDate
FROM Person AS p LEFT JOIN Passport AS ps
ON p.personID = ps.personID;