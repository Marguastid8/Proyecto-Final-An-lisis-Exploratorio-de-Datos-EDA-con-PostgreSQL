# Proyecto-Final-Analisis-Exploratorio-de-Datos-EDA-con-PostgreSQL

**Descripción del Problema de Negocio**
Una empresa dedicada a la comercialización de productos tecnológicos desea comprender mejor el comportamiento de compra de sus clientes. Mediante este proyecto realizaré un análisis exploratorio de datos utilizando PostgreSQL para identificar patrones de consumo, detectar oportunidades de mejora y generar información útil para la toma de decisiones estratégicas.

**Objetivo del Proyecto**
A través de este proyecto:

--Crearé una base de datos relacional en PostgreSQL.
--Organizaré la información mediante tablas relacionadas.
--Limpiaré los datos identificando valores nulos en columnas críticas.
--Realizaré consultas analíticas utilizando JOIN, GROUP BY, SUM, CASE y funciones de ventana.
--Interpretaré los resultados obtenidos para generar conclusiones orientadas al negocio.

**Estructura de la Base de Datos**
Trabajaré con las siguientes tablas:

**Tabla: clientes**
Almacenaré información básica de los clientes.

Campos principales:
--cliente_id
--nombre
--ciudad

**Tabla: productos**
Almacenaré información de los productos disponibles.

Campos principales:
--producto_id
--nombre_producto
--categoria
--precio

**Tabla: pedidos**
Registraré las compras realizadas por cada cliente.

Campos principales:
--pedido_id
--cliente_id
--producto_id
--fecha_pedido
--cantidad


**Etapa de Limpieza de Datos**
Antes de realizar el análisis:

--Identificaré valores nulos en columnas críticas.
--Aplicaré COALESCE para gestionar precios faltantes.
--Verificaré la consistencia de los tipos de datos.
--Confirmaré que las fechas utilicen el tipo DATE.
--Confirmaré que los precios utilicen el tipo NUMERIC.

Ejemplo aplicado:

COALESCE(precio,0)
Esta etapa me permitirá evitar errores durante los cálculos de ventas y gastos, garantizando resultados más consistentes y confiables.

**Análisis que Realizaré**
1. Top 5 Clientes por Gasto Total
Calcularé el gasto total de cada cliente para identificar a los compradores más importantes para la empresa.

Herramientas utilizadas:
--JOIN
--GROUP BY
--SUM

2. Ventas Totales por Mes
Analizaré el comportamiento de las ventas a lo largo del tiempo para identificar tendencias comerciales.

Herramientas utilizadas:
--DATE_TRUNC
--SUM
--GROUP BY

3. Tres Productos Menos Vendidos
Identificaré los productos con menor volumen de ventas para detectar posibles oportunidades de mejora, promociones o cambios en la estrategia comercial.

Herramientas utilizadas:
--JOIN
--SUM
--ORDER BY

4. Ranking de Productos por Categoría
Aplicaré una función de ventana para clasificar los productos según su nivel de ventas dentro de cada categoría.

Herramienta utilizada:
--RANK()

5. Segmentación de Clientes
Clasificaré a los clientes según su gasto total utilizando reglas de negocio definidas mediante CASE.

Herramienta utilizada:
--CASE


**Hallazgos Esperados**
Mediante este análisis buscaré:

--Identificar a los clientes con mayor contribución económica.
--Detectar períodos de mayor actividad comercial.
--Reconocer productos con bajo desempeño de ventas.
--Comparar el rendimiento de productos dentro de una misma categoría.
--Segmentar clientes para futuras estrategias de marketing y fidelización.


**Interpretación de Resultados**

Con base en los análisis realizados, esperaré identificar qué clientes generan mayores ingresos para la empresa y cuáles podrían considerarse clientes estratégicos para futuras acciones de fidelización.

Asimismo, analizaré la evolución mensual de las ventas para detectar posibles patrones de comportamiento y periodos con mayor actividad comercial, permitiendo comprender mejor la dinámica del negocio.

La identificación de productos con bajas ventas permitirá proponer acciones correctivas, como promociones específicas, revisión de precios o ajustes en la estrategia de comercialización.

Por otro lado, el ranking de productos dentro de cada categoría facilitará la comparación entre productos similares, ayudando a identificar cuáles presentan un mejor desempeño comercial.

Finalmente, la segmentación de clientes según su nivel de gasto permitirá diseñar estrategias de marketing más efectivas, enfocadas en las necesidades y características de cada grupo de clientes.

**Conclusiones de Negocio**

A través de este proyecto demostraré cómo los datos pueden transformarse en información útil para la toma de decisiones.

Los análisis realizados permitirán identificar oportunidades para fortalecer la relación con los clientes más valiosos, optimizar la gestión de productos con menor demanda y comprender mejor las tendencias de ventas a lo largo del tiempo.

Asimismo, la aplicación de técnicas de limpieza de datos y consultas avanzadas en PostgreSQL contribuirá a generar información más precisa y confiable para apoyar estrategias comerciales futuras.

**Instrucciones para Ejecutar el Proyecto**

--Paso 1
Crear la base de datos:
CREATE DATABASE capstone_project;

--Paso 2
Ejecutar el archivo:
estructura.sql
para crear las tablas e insertar los datos iniciales.

--Paso 3
Ejecutar el archivo:
analisis.sql
para realizar las consultas analíticas.

--Paso 4
Revisar los resultados obtenidos en PostgreSQL o DBeaver.

**Tecnologías Utilizadas**
PostgreSQL
DBeaver
SQL
GitHub

**Archivos del Repositorio**
El repositorio incluiye:

estructura.sql
analisis.sql
README.md


Estos archivos permitirán reproducir completamente el proyecto y comprender tanto la estructura de la base de datos como los análisis realizados.

**Autor**
Nombre: María Bastida

**Proyecto desarrollado como parte del Proyecto Final (Capstone) de PostgreSQL y Análisis de Datos.**
