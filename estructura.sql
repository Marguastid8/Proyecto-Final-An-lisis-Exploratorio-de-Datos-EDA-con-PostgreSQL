/*
----------------------------------------------------
PROYECTO FINAL - ANALISIS DE DATOS CON POSTGRESQL
ARCHIVO: estructura.sql
----------------------------------------------------
*/

----------------------------------------------------
-- ELIMINACION DE TABLAS SI EXISTEN
----------------------------------------------------

DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS productos CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;

----------------------------------------------------
-- CREACION DE TABLAS
----------------------------------------------------

CREATE TABLE clientes (
    cliente_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100)
);

CREATE TABLE productos (
    producto_id SERIAL PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    precio NUMERIC(10,2)
);

CREATE TABLE pedidos (
    pedido_id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES clientes(cliente_id),
    producto_id INT REFERENCES productos(producto_id),
    fecha_pedido DATE,
    cantidad INT
);

----------------------------------------------------
-- INSERCION DE CLIENTES
----------------------------------------------------

INSERT INTO clientes (nombre, ciudad)
VALUES
('Alexandra Ruiz','Monterrey'),
('Alejandro Diaz','Guadalajara'),
('Mariana Garduño','Ciudad de Mexico'),
('Sandra Garduño','Puebla'),
('Israel Suarez','Monterrey');

----------------------------------------------------
-- INSERCION DE PRODUCTOS
----------------------------------------------------

INSERT INTO productos (nombre_producto, categoria, precio)
VALUES
('Laptop','Tecnologia',18000.00),
('Mouse','Tecnologia',350.00),
('Teclado','Tecnologia',800.00),
('Monitor','Tecnologia',4500.00),
('Impresora','Oficina',NULL);

----------------------------------------------------
-- INSERCION DE PEDIDOS
----------------------------------------------------

INSERT INTO pedidos (cliente_id, producto_id, fecha_pedido, cantidad)
VALUES
(1,1,'2024-01-10',1),
(1,2,'2024-01-10',2),
(2,1,'2024-02-15',1),
(2,3,'2024-02-15',1),
(3,4,'2024-03-01',1),
(4,2,'2024-03-12',3),
(5,3,'2024-04-08',2),
(3,2,'2024-04-15',5),
(1,4,'2024-05-03',1),
(2,2,'2024-05-21',4);

----------------------------------------------------
-- VERIFICACION DE DATOS CARGADOS
----------------------------------------------------

SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM pedidos;