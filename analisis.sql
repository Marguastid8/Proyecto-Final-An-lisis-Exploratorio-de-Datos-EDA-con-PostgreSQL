/*
----------------------------------------------------
PROYECTO FINAL - ANALISIS DE DATOS CON POSTGRESQL
ARCHIVO: analisis.sql
----------------------------------------------------
*/

----------------------------------------------------
-- ETAPA DE LIMPIEZA DE DATOS
----------------------------------------------------

-- Revisaré los productos que tengan precios nulos.
-- Aplicaré COALESCE para evitar errores en los cálculos.

SELECT
    producto_id,
    nombre_producto,
    COALESCE(precio,0) AS precio_corregido
FROM productos;

----------------------------------------------------
-- ANALISIS 1
-- TOP 5 CLIENTES POR GASTO TOTAL
----------------------------------------------------

-- Calcularé el gasto total realizado por cada cliente para identificar a los clientes más valiosos.

SELECT
    c.nombre,
    SUM(p.cantidad * COALESCE(pr.precio,0)) AS gasto_total
FROM clientes c
JOIN pedidos p
    ON c.cliente_id = p.cliente_id
JOIN productos pr
    ON p.producto_id = pr.producto_id
GROUP BY c.nombre
ORDER BY gasto_total DESC
LIMIT 5;

----------------------------------------------------
-- ANALISIS 2
-- VENTAS TOTALES POR MES
----------------------------------------------------

-- Analizaré la evolución mensual de las ventas para identificar tendencias comerciales.

SELECT
    DATE_TRUNC('month', p.fecha_pedido)::DATE AS mes,
    SUM(p.cantidad * COALESCE(pr.precio,0)) AS ventas_totales
FROM pedidos p
JOIN productos pr
    ON p.producto_id = pr.producto_id
GROUP BY DATE_TRUNC('month', p.fecha_pedido)
ORDER BY mes;

----------------------------------------------------
-- ANALISIS 3
-- TRES PRODUCTOS MENOS VENDIDOS
----------------------------------------------------

-- Identificaré los productos con menor volumen de ventas. Esto permitirá detectar oportunidades de mejora.

SELECT
    pr.nombre_producto,
    SUM(p.cantidad) AS unidades_vendidas
FROM productos pr
JOIN pedidos p
    ON pr.producto_id = p.producto_id
GROUP BY pr.nombre_producto
ORDER BY unidades_vendidas ASC
LIMIT 3;

----------------------------------------------------
-- ANALISIS 4
-- RANKING DE PRODUCTOS POR CATEGORIA
----------------------------------------------------

-- Utilizaré una función de ventana para clasificar los productos según sus ventas dentro de cada categoría.

WITH ventas_categoria AS (

    SELECT
        pr.categoria,
        pr.nombre_producto,
        SUM(p.cantidad) AS total_vendido

    FROM productos pr
    JOIN pedidos p
        ON pr.producto_id = p.producto_id

    GROUP BY
        pr.categoria,
        pr.nombre_producto
)

SELECT
    categoria,
    nombre_producto,
    total_vendido,

    RANK() OVER (
        PARTITION BY categoria
        ORDER BY total_vendido DESC
    ) AS ranking_categoria

FROM ventas_categoria;

----------------------------------------------------
-- ANALISIS 5
-- SEGMENTACION DE CLIENTES
----------------------------------------------------

-- Aplicaré CASE para clasificar a los clientes según el monto total gastado.

SELECT
    c.nombre,

    SUM(
        p.cantidad * COALESCE(pr.precio,0)
    ) AS gasto_total,

    CASE

        WHEN SUM(
            p.cantidad * COALESCE(pr.precio,0)
        ) > 20000
            THEN 'Cliente Premium'

        WHEN SUM(
            p.cantidad * COALESCE(pr.precio,0)
        ) > 5000
            THEN 'Cliente Frecuente'

        ELSE 'Cliente Regular'

    END AS categoria_cliente

FROM clientes c

JOIN pedidos p
    ON c.cliente_id = p.cliente_id

JOIN productos pr
    ON p.producto_id = pr.producto_id

GROUP BY c.nombre

ORDER BY gasto_total DESC;