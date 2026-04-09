-- AUTHOR: LESLIE TERESA MIRANDA
-- Created: 20260402
-- Description: CreateDB
-- P01R01LTMF: 01CreateDataBase

BEGIN TRY
    IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = 'BIENESTAR_BD')
    BEGIN
        CREATE DATABASE BIENESTAR_BD;
        PRINT 'Base de datos BIENESTAR_BD creada correctamente.';
    END
    ELSE
    BEGIN
        PRINT 'La base de datos BIENESTAR_BD ya existe.';
    END
END TRY
BEGIN CATCH
    THROW;
END CATCH
GO