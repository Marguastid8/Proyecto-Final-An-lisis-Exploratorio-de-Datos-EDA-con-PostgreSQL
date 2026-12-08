# Proyecto-Final-Analisis-Exploratorio-de-Datos-EDA-con-PostgreSQL

**Descripción del Problema de Negocio**
Una empresa dedicada a la comercialización de productos tecnológicos busca comprender mejor el comportamiento de compra de sus clientes. Para ello desarrollé un análisis exploratorio de datos utilizando PostgreSQL con el objetivo de identificar patrones de consumo, clientes de alto valor, tendencias de ventas y oportunidades de mejora que permitan apoyar la toma de decisiones comerciales.

**Objetivo del Proyecto**
Este proyecto tuvo como objetivo:

--Crear una base de datos relacional en PostgreSQL.
--Organizar la información mediante tablas relacionadas.
--Limpiar los datos identificando valores nulos en columnas críticas.
--Realizar consultas analíticas utilizando JOIN, GROUP BY, SUM, CASE y funciones de ventana.
--Interpretar los resultados obtenidos para generar conclusiones orientadas al negocio.

**Estructura de la Base de Datos**
El proyecto trabaja con las siguientes tablas:

**Tabla: clientes**
Almacena información básica de los clientes.

Campos principales:
--cliente_id
--nombre
--ciudad

**Tabla: productos**
Almacena información de los productos disponibles.

Campos principales:
--producto_id
--nombre_producto
--categoria
--precio

**Tabla: pedidos**
Registra las compras realizadas por los clientes.

Campos principales:
--pedido_id
--cliente_id
--producto_id
--fecha_pedido
--cantidad

**Etapa de Limpieza de Datos**
Antes de realizar el análisis identifiqué la existencia de valores nulos en la columna precio.

Para evitar errores en los cálculos apliqué:

--COALESCE(precio,0)

Además, verigiqué el uso correcto de los tipos de datos:

--DATE para fechas.
--NUMERIC(10,2) para precios.
--INTEGER para cantidades.

Esta etapa permitió garantizar resultados consistentes durante el análisis.

**Consultas Realizadas**

1. Top 5 Clientes por Gasto Total
Se calculó el gasto total realizado por cada cliente mediante JOIN, GROUP BY y SUM.

**Objetivo de negocio:**

Identificar a los clientes más valiosos para desarrollar estrategias de fidelización y retención.

2. Ventas Totales por Mes
Se analizaron las ventas agrupadas por mes utilizando DATE_TRUNC().

**Objetivo de negocio:**

Detectar períodos de alta y baja actividad comercial para mejorar la planificación de ventas e inventario.

3. Tres Productos Menos Vendidos
Se identificaron los productos con menor volumen de ventas.

**Objetivo de negocio:**

Detectar productos con bajo desempeño que podrían requerir promociones o estrategias comerciales específicas.

4. Ranking de Productos por Categoría
Se utilizó la función de ventana RANK() para clasificar los productos según sus ventas dentro de cada categoría.

**Objetivo de negocio:**

Comparar el desempeño de productos similares e identificar líderes de venta dentro de cada segmento.

5. Segmentación de Clientes
Se utilizó CASE para clasificar clientes según su nivel de gasto.

**Objetivo de negocio:**

Crear segmentos de clientes que permitan campañas comerciales más efectivas.

**Hallazgos Principales**

--Top Clientes por Gasto
Alexandra Ruiz registró el mayor gasto total aproximado con $23,200, seguida por Alejandro Díaz con alrededor de $20,200.

**Interpretación**
Estos clientes representan el segmento de mayor valor económico para la empresa. Su comportamiento de compra indica una oportunidad para implementar programas de fidelización, beneficios exclusivos y campañas personalizadas orientadas a incrementar su permanencia y frecuencia de compra.

--Tendencia Temporal de Ventas
Las mayores ventas se concentraron durante los primeros meses analizados, especialmente en enero y febrero.

**Interpretación**
La demanda estuvo impulsada principalmente por la venta de laptops, producto que generó una contribución significativa a la facturación total. Este comportamiento permite identificar productos clave para la generación de ingresos.

--Análisis de Productos
El Mouse registró el mayor volumen de ventas en unidades, mientras que Laptop y Teclado mostraron una menor rotación.

**Interpretación**
Los productos con mayor volumen de ventas no necesariamente son los que generan más ingresos. Aunque las laptops presentan una menor rotación, su precio elevado produce un impacto considerable en la facturación total.

--Ranking por Categoría
La función RANK() permitió identificar el posicionamiento de cada producto dentro de su categoría.

**Interpretación**
Esta información permite priorizar productos líderes y detectar oportunidades de mejora para aquellos con menor participación dentro de su segmento.

--Segmentación de Clientes
Los clientes fueron clasificados en categorías Premium, Frecuentes y Regulares según su gasto acumulado.

**Interpretación**
La segmentación facilita la creación de campañas diferenciadas, permitiendo asignar recursos de marketing de forma más eficiente.

**Conclusiones de Negocio**
El análisis permitió identificar que Alexandra Ruiz y Alejandro Díaz son los clientes con mayor contribución económica para la empresa.

Así mismo, se observó que las laptops generan una parte importante de los ingresos totales, aun cuando otros productos presentan una mayor cantidad de unidades vendidas.

Por otra parte, el Mouse mostró una alta rotación, lo que sugiere una oportunidad para implementar estrategias de venta cruzada junto con productos de mayor valor como la Laptop y el Monitor.

Como **recomendación estratégica**, la empresa podría implementar un programa VIP para clientes con gastos superiores a $20,000 y diseñar promociones combinadas entre productos de alta rotación y productos de mayor margen de ganancia.

Estos resultados demuestran cómo PostgreSQL puede utilizarse para transformar datos operativos en información accionable que apoye la toma de decisiones comerciales.

**Instrucciones para Ejecutar el Proyecto**

Paso 1
Crear la base de datos:

CREATE DATABASE capstone_project;

Paso 2
Ejecutar el archivo:

estructura.sql
para crear las tablas e insertar los datos.

Paso 3
Ejecutar el archivo:

analisis.sql
para ejecutar las consultas analíticas.

Paso 4
Revisar los resultados obtenidos en PostgreSQL o DBeaver.

**Tecnologías Utilizadas**
--PostgreSQL
--DBeaver
--SQL
--GitHub

**Archivos del Repositorio**
--estructura.sql
--analisis.sql
--README.md


**Autor**
Nombre: María Bastida

**Proyecto desarrollado como parte del Proyecto Final (Capstone) de PostgreSQL y Análisis de Datos.**
