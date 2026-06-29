-- ══════════════════════════════════════════
-- TechStore — Consultas Básicas SELECT
-- Autor: Lautaro Méndez
-- Fecha: 29/06/2025
-- ══════════════════════════════════════════


-- Consulta 1: Exploración general de la tabla sales
-- Se usa SELECT * cuando estamos en etapa de exploración inicial o debugging,
-- para entender rápidamente la estructura y contenido de una tabla.
-- En producción NO se recomienda: expone columnas innecesarias, consume más
-- recursos, y puede romper el código si la estructura de la tabla cambia.

SELECT *
FROM sales;


-- Consulta 2: Selección de columnas específicas para finanzas
-- El equipo de finanzas solo necesita identificar al cliente,
-- el producto vendido y el monto total de la transacción.

SELECT customer_id, product_id, total_amount
FROM sales;


-- Consulta 3: Selección con alias en español para stakeholders
-- Se renombran las columnas con AS para que el equipo de finanzas
-- pueda interpretar el reporte sin necesidad de conocer la base de datos.

SELECT
    order_date     AS fecha_pedido,
    product_name   AS nombre_producto,
    quantity       AS cantidad_unidades
FROM sales;
