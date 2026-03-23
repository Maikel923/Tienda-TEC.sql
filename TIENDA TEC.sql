CREATE DATABASE TIENDA_TEC;
GO

USE TIENDA_TEC;
GO

CREATE TABLE PRODUCTO (
    IdProducto INT IDENTITY(1,1) PRIMARY KEY,
    Descripcion VARCHAR(100),
    Precio FLOAT,
    Stock INT
);

CREATE TABLE VENTA (
    IdVenta INT IDENTITY(1,1) PRIMARY KEY,
    IdProducto INT,
    Cantidad INT,
    Fecha DATETIME,
    FOREIGN KEY (IdProducto) REFERENCES PRODUCTO(IdProducto)
);

INSERT INTO PRODUCTO (Descripcion, Precio, Stock) VALUES
('Laptop Pro', 900, 10),
('Mouse Gamer', 50, 25),
('Teclado Mecánico', 120, 15),
('Monitor HD', 300, 8),
('Audífonos Pro', 80, 20);

UPDATE PRODUCTO
SET Precio = Precio * 1.15;

DELETE FROM PRODUCTO
WHERE Stock = 0;

-- Entre 100 y 1000
SELECT * FROM PRODUCTO
WHERE Precio BETWEEN 100 AND 1000;

-- Que contengan "Pro"
SELECT * FROM PRODUCTO
WHERE Descripcion LIKE '%Pro%';

-- Total inventario
SELECT SUM(Precio * Stock) AS TotalInventario
FROM PRODUCTO;

-- Promedio
SELECT AVG(Precio) AS PromedioPrecio
FROM PRODUCTO;

CREATE PROCEDURE sp_CatalogoOrdenado
AS
BEGIN
    SELECT * FROM PRODUCTO
    ORDER BY Precio DESC;
END;
GO

CREATE PROCEDURE sp_AlertaExistencias
    @Limite INT
AS
BEGIN
    SELECT * FROM PRODUCTO
    WHERE Stock < @Limite;
END;
GO

CREATE PROCEDURE sp_RegistrarTransaccion
    @IdProducto INT,
    @Cantidad INT
AS
BEGIN
    INSERT INTO VENTA (IdProducto, Cantidad, Fecha)
    VALUES (@IdProducto, @Cantidad, GETDATE());
END;
GO

CREATE PROCEDURE sp_CambiarCosto
    @IdProducto INT,
    @NuevoPrecio FLOAT
AS
BEGIN
    UPDATE PRODUCTO
    SET Precio = @NuevoPrecio
    WHERE IdProducto = @IdProducto;
END;

SELECT IdProducto, SUM(Cantidad) AS TotalVendido
FROM VENTA
GROUP BY IdProducto;