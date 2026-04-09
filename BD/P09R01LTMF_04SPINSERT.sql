USE BIENESTAR_BD;
GO

IF OBJECT_ID('dbo.sp_InsertRegistroCliente', 'P') IS NOT NULL
    DROP PROCEDURE dbo.sp_InsertRegistroCliente;
GO

CREATE PROCEDURE dbo.sp_InsertRegistroCliente
    @IdCliente INT,
    @Nombre VARCHAR(100),
    @ApPaterno VARCHAR(100),
    @ApMaterno VARCHAR(100),
    @TipoDeCuenta VARCHAR(50),
    @Cantidad DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    -- Validar que el cliente exista en ClientesLogin
    IF NOT EXISTS (SELECT 1 FROM dbo.ClientesLogin WHERE IdCliente = @IdCliente)
    BEGIN
        RAISERROR('El IdCliente no existe en ClientesLogin.', 16, 1);
        RETURN;
    END

    -- Validar que no exista ya un registro para ese cliente
    IF EXISTS (SELECT 1 FROM dbo.RegistroClientes WHERE IdCliente = @IdCliente)
    BEGIN
        RAISERROR('Ya existe un registro para este cliente.', 16, 1);
        RETURN;
    END

    -- Insertar el registro
    INSERT INTO dbo.RegistroClientes
    (IdCliente, Nombre, ApPaterno, ApMaterno, TipoDeCuenta, Cantidad)
    VALUES
    (@IdCliente, @Nombre, @ApPaterno, @ApMaterno, @TipoDeCuenta, @Cantidad);

    PRINT 'RegistroCliente insertado correctamente.';
END
GO


    
	



SELECT IdCliente, Nombre FROM dbo.ClientesLogin;
