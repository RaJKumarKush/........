CREATE DATABASE RegistrationDB;
GO
USE RegistrationDB;

CREATE TABLE RegistrationTable
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100),
    Mobile NVARCHAR(10),
    Email NVARCHAR(150),
    Gender NVARCHAR(10),
    States NVARCHAR(50),
    Age INT,
    City NVARCHAR(100),
    OTP NVARCHAR(10)
);

CREATE PROCEDURE SP_InsertRegistration
    @Name   NVARCHAR(100),
    @Mobile NVARCHAR(10),
    @Email  NVARCHAR(150),
    @Gender NVARCHAR(10),
    @States NVARCHAR(50),
    @Age    INT,
    @City   NVARCHAR(100),
    @OTP    NVARCHAR(10)
AS
BEGIN
    INSERT INTO RegistrationTable
    (Name, Mobile, Email, Gender, States, Age, City, OTP)
    VALUES
    (@Name, @Mobile, @Email, @Gender, @States, @Age, @City, @OTP)
END

CREATE PROCEDURE SP_GetAllRegistration
AS
BEGIN
    SELECT * FROM RegistrationTable ORDER BY Id DESC;
END

CREATE PROCEDURE SP_GetRegistrationById
    @Id INT
AS
BEGIN
    SELECT * FROM RegistrationTable WHERE Id = @Id;
END

CREATE PROCEDURE SP_UpdateRegistration
    @Id INT,
    @Name NVARCHAR(100),
    @Mobile NVARCHAR(10),
    @Email NVARCHAR(150),
    @Gender NVARCHAR(10),
    @States NVARCHAR(50),
    @Age INT,
    @City NVARCHAR(100),
    @OTP NVARCHAR(10)
AS
BEGIN
    UPDATE RegistrationTable
    SET 
        Name=@Name,
        Mobile=@Mobile,
        Email=@Email,
        Gender=@Gender,
        States=@States,
        Age=@Age,
        City=@City,
        OTP=@OTP
    WHERE Id=@Id
END

CREATE PROCEDURE SP_DeleteRegistration
    @Id INT
AS
BEGIN
    DELETE FROM RegistrationTable WHERE Id = @Id;
END
