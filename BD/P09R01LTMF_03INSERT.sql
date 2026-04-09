

INSERT INTO [dbo].[ClientesLogin] (Nombre, Correo, Contrasena) VALUES
('Juan Perez', 'juan.perez@gmail.com', '123456'),
('Ana Garcia', 'ana.garcia@gmail.com', '123456'),
('Carlos Hernandez', 'carlos.hdz@gmail.com', '123456'),
('Maria Lopez', 'maria.lopez@gmail.com', '123456'),
('Luis Ramirez', 'luis.ramirez@gmail.com', '123456');

IF NOT EXISTS (SELECT 1 FROM dbo.ClientesLogin WHERE Correo = 'juan.perez@gmail.com')
    INSERT INTO dbo.ClientesLogin (Nombre, Correo, Contrasena) 
    VALUES ('Juan Perez', 'juan.perez@gmail.com', '123456');

-- Repetir para los otros 4