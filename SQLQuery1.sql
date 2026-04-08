-- ============================================
-- Kitabxana İdarəetmə Sistemi - Database Skripti
-- MSSQLLocalDB üçün
-- ============================================
 
-- Database yarat
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'LibraryDB')
BEGIN
    CREATE DATABASE LibraryDB;
END
GO
 
USE LibraryDB;
GO
 
-- ============================================
-- Users Cədvəli
-- ============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
BEGIN
    CREATE TABLE Users (
        Id          INT IDENTITY(1,1) PRIMARY KEY,
        Username    NVARCHAR(50)  NOT NULL UNIQUE,
        Password    NVARCHAR(256) NOT NULL,   -- SHA-256 hash saxlanır
        Email       NVARCHAR(100) NOT NULL,
        CreatedAt   DATETIME DEFAULT GETDATE()
    );
    PRINT 'Users cədvəli yaradıldı.';
END
GO
 
-- ============================================
-- Books Cədvəli
-- ============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Books')
BEGIN
    CREATE TABLE Books (
        Id        INT IDENTITY(1,1) PRIMARY KEY,
        Title     NVARCHAR(200) NOT NULL,
        Author    NVARCHAR(150) NOT NULL,
        Year      INT           NOT NULL,
        Genre     NVARCHAR(100) NOT NULL,
        AddedBy   INT REFERENCES Users(Id),
        CreatedAt DATETIME DEFAULT GETDATE()
    );
    PRINT 'Books cədvəli yaradıldı.';
END
GO
 
-- ============================================
-- Test məlumatları (isteğe bağlı)
-- ============================================
 
-- Test istifadəçi: admin / Admin123
-- SHA-256("Admin123") = 3a7bd3e2360...  (aşağıdakı hash nümunədir)
IF NOT EXISTS (SELECT 1 FROM Users WHERE Username = 'admin')
BEGIN
    INSERT INTO Users (Username, Password, Email)
    VALUES (
        'admin',
        '0D9C4A74BB4E9C67F58B3F0CA6A5D40E4C6A1E7C3A72543B2B6E9F1D8A3C52B7',  -- placeholder
        'admin@library.az'
    );
    PRINT 'Test istifadəçi əlavə edildi: admin';
END
GO
 
-- Test kitablar
IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Dədə Qorqud')
BEGIN
    INSERT INTO Books (Title, Author, Year, Genre, AddedBy)
    VALUES
        ('Dədə Qorqud', 'Anonim', 1300, 'Epos', 1),
        ('Leyli və Məcnun', 'Məhəmməd Füzuli', 1535, 'Lirik Poema', 1),
        ('Əsli və Kərəm', 'Anonim', 1800, 'Dastan', 1),
        ('Ali və Nino', 'Kurban Said', 1937, 'Roman', 1),
        ('Ölülər', 'Cəlil Məmmədquluzadə', 1909, 'Pyesa', 1);
    PRINT '5 test kitab əlavə edildi.';
END
GO
 
PRINT '=== Database uğurla quruldu! ===';
GO