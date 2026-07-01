--BodegaTech — Script de Inventario
-- Autor: Sofia D. Calabria.
-- Fecha: 01/07/2026.
-----------------------------------------------------------------------
--Seccion DDL.---------------------------------------------------------
--Eliminamos en caso de que existiera la tabla de inventario.
DROP TABLE IF EXISTS inventario;

-- Ahora vamos a crear la tabla de inventario
CREATE TABLE inventario (
   id_producto INT PRIMARY KEY,
   nombre_producto VARCHAR (100) NOT NULL,	 
   categoria VARCHAR (50), 
   precio_unitario DECIMAL (10,2) NOT NULL,
   stock_actual INTEGER NOT NULL,
   stock_minimo INTEGER NOT NULL,
   fecha_ingreso DATE,
   activo BOOLEAN
);
--Use INT para que sean numeros enteros.
--Use VARCHAR para un nombre de producto completo.
--USE INTEGER para que los stocks, sean numeros enteros sin decimales. 
SELECT * FROM inventario;
----------------------------------------------------------------------
--Seccion DML.--------------------------------------------------------
--Vamos a insertar valores a la tabla de inventario.
INSERT INTO inventario (id_producto, nombre_producto, categoria, precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES
    ('1','Laptop Pro 15', 'Computación','1200.00', '15','3','2024-01-10','1'),
	('2','Mouse Inalámbrico','Accesorios','28.00','80','10','2024-01-10','1'),
	('3','Monitor 4K 27"','Computación','450.00','12','2','2024-01-15','1'),
	('4','Teclado Mecánico','Accesorios','95.00','40','5','2024-01-15','1'),
	('5','Laptop Basic 14','Computación','650.00','20','3','2024-02-01','1'),
	('6','Auriculares BT Pro','Audio','120.00','35','5','2024-02-01','1'),
	('7','Hub USB-C 7 puertos','Accesorios','45.00','60','10','2024-02-10','1'),
	('8','Webcam HD 1080p','Accesorios','85.00','25','5','2024-02-10','1'),
	('9','SSD Externo 1TB','Almacenamiento','130.00','18','3','2024-03-01','1'),
	('10','Parlante Bluetooth','Audio','60.00','45','8','2024-03-01','1');

SELECT * FROM inventario;

--Ahora vamos a actualizar el stock actual de algunos productos.
UPDATE inventario SET stock_actual=stock_actual - 3
WHERE id_producto = 1;
SELECT * FROM inventario;

UPDATE inventario SET stock_actual=stock_actual - 12
WHERE id_producto = 2;
SELECT * FROM inventario;

UPDATE inventario SET stock_actual=stock_actual - 5
WHERE id_producto = 6;
SELECT * FROM inventario;

--Dejar inactivo el id_producto 8 (Webcam HD 1080p).
UPDATE inventario SET activo = false
WHERE id_producto = 8;
SELECT * FROM inventario;



