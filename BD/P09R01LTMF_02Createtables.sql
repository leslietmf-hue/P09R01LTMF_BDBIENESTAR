USE BIENESTAR_BD;
GO

BEGIN TRANSACTION;
BEGIN TRY

    IF NOT EXISTS (
        SELECT 1 
        FROM INFORMATION_SCHEMA.TABLES 
        WHERE TABLE_NAME = 'ClientesLogin' 
        AND TABLE_SCHEMA = 'dbo'
    )
    BEGIN

        CREATE TABLE [dbo].[ClientesLogin](
            [IdCliente] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            [Nombre] VARCHAR(100) NOT NULL,
            [Correo] VARCHAR(100) NOT NULL UNIQUE,
            [Contrasena] VARCHAR(255) NOT NULL
        );

        PRINT 'Tabla ClientesLogin creada correctamente.';
    END
    ELSE
    BEGIN
        PRINT 'La tabla [dbo].[ClientesLogin] ya existe.';
    END

    COMMIT TRANSACTION; -- Confirmar cambios

END TRY 
BEGIN CATCH 
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW; 
END CATCH;
GO


---------------------------------
USE BIENESTAR_BD;
GO

BEGIN TRANSACTION;
BEGIN TRY

    IF NOT EXISTS (
        SELECT 1 
        FROM INFORMATION_SCHEMA.TABLES 
        WHERE TABLE_NAME = 'Transferencias' 
        AND TABLE_SCHEMA = 'dbo'
    )
    BEGIN

        CREATE TABLE [dbo].[Transferencias](
            [IdTransferencia] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            [IdCliente] INT NOT NULL,
            [Monto] DECIMAL(10,2) NOT NULL,
            [Fecha] DATETIME NOT NULL DEFAULT GETDATE(),
            [CorreoDestino] VARCHAR(100) NOT NULL,

            CONSTRAINT FK_Transferencias_ClientesLogin 
            FOREIGN KEY (IdCliente) 
            REFERENCES [dbo].[ClientesLogin](IdCliente)
        );

        PRINT 'Tabla Transferencias creada correctamente.';
    END
    ELSE
    BEGIN
        PRINT 'La tabla [dbo].[Transferencias] ya existe.';
    END

    COMMIT TRANSACTION;

END TRY 
BEGIN CATCH 
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW; 
END CATCH;
GO



---------------------------------------------------
USE BIENESTAR_BD;
GO

BEGIN TRANSACTION;
BEGIN TRY

    IF NOT EXISTS (
        SELECT 1 
        FROM INFORMATION_SCHEMA.TABLES 
        WHERE TABLE_NAME = 'Movimientos' 
        AND TABLE_SCHEMA = 'dbo'
    )
    BEGIN

        CREATE TABLE [dbo].[Movimientos](
            [IdMovimiento] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            [IdCliente] INT NOT NULL,
            [Monto] DECIMAL(10,2) NOT NULL,
            [Fecha] DATETIME NOT NULL DEFAULT GETDATE(),

            CONSTRAINT FK_Movimientos_ClientesLogin 
            FOREIGN KEY (IdCliente) 
            REFERENCES [dbo].[ClientesLogin](IdCliente)
        );

        PRINT 'Tabla Movimientos creada correctamente.';
    END
    ELSE
    BEGIN
        PRINT 'La tabla [dbo].[Movimientos] ya existe.';
    END

    COMMIT TRANSACTION;

END TRY 
BEGIN CATCH 
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW; 
END CATCH;
GO

---------------------------------
USE BIENESTAR_BD;
GO

BEGIN TRANSACTION;
BEGIN TRY

    IF NOT EXISTS (
        SELECT 1 
        FROM INFORMATION_SCHEMA.TABLES 
        WHERE TABLE_NAME = 'RegistroClientes' 
        AND TABLE_SCHEMA = 'dbo'
    )
    BEGIN

        CREATE TABLE [dbo].[RegistroClientes](
            [IdRegistro] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            [IdCliente] INT NOT NULL UNIQUE, -- relación 1 a 1
            [Nombre] VARCHAR(100) NOT NULL,
            [ApPaterno] VARCHAR(100) NOT NULL,
            [ApMaterno] VARCHAR(100) NOT NULL,
            [TipoDeCuenta] VARCHAR(50) NOT NULL,
            [Cantidad] DECIMAL(10,2) NOT NULL,

            CONSTRAINT FK_RegistroClientes_ClientesLogin 
            FOREIGN KEY (IdCliente) 
            REFERENCES [dbo].[ClientesLogin](IdCliente)
        );

        PRINT 'Tabla RegistroClientes creada correctamente.';
    END
    ELSE
    BEGIN
        PRINT 'La tabla [dbo].[RegistroClientes] ya existe.';
    END

    COMMIT TRANSACTION;

END TRY 
BEGIN CATCH 
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW; 
END CATCH;
GO

--