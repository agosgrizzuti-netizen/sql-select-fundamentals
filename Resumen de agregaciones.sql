-- ============================================================
-- Proyecto: RetailPro
-- Base de datos: Ventas_Tech_DB
-- Archivo: m4_consultas_negocio.sql
-- Módulo 4: Extrayendo métricas clave con SQL
-- Descripción: Consultas de agregación (COUNT, SUM, AVG, MIN, MAX)
--              sobre la tabla ventas, para responder preguntas
--              de negocio del equipo comercial.
-- ============================================================


-- ------------------------------------------------------------
-- Consulta 1: Resumen ejecutivo mensual
-- Total facturado, cantidad de pedidos y ticket promedio,
-- agrupados por mes.
-- ------------------------------------------------------------
SELECT
    EXTRACT(MONTH FROM fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY EXTRACT(MONTH FROM fecha_venta)
ORDER BY mes;


-- ------------------------------------------------------------
-- Consulta 2: Ranking de productos
-- Top 5 de productos por total facturado, mostrando también
-- las unidades vendidas.
-- ------------------------------------------------------------
SELECT
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_generado
FROM ventas
GROUP BY id_producto
ORDER BY total_generado DESC
LIMIT 5;


-- ------------------------------------------------------------
-- Consulta 3: Clientes recurrentes
-- Clientes que hicieron más de un pedido, con la cantidad
-- de pedidos y el total gastado.
-- ------------------------------------------------------------
SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;


-- ------------------------------------------------------------
-- Consulta 4: Meses por encima/por debajo del promedio
-- Total facturado por mes, comparado contra el promedio
-- mensual general de toda la tabla.
-- ------------------------------------------------------------
SELECT
    EXTRACT(MONTH FROM fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    CASE
        WHEN SUM(cantidad * precio_unitario) > (
            SELECT AVG(total_mes)
            FROM (
                SELECT SUM(cantidad * precio_unitario) AS total_mes
                FROM ventas
                GROUP BY EXTRACT(MONTH FROM fecha_venta)
            ) AS promedios_mensuales
        ) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM ventas
GROUP BY EXTRACT(MONTH FROM fecha_venta)
ORDER BY mes;


-- ============================================================
-- Hallazgos (revisar y ajustar según los resultados reales
-- obtenidos al ejecutar las consultas sobre Ventas_Tech_DB)
-- ============================================================
-- 1. El producto que aparece primero en el ranking de la Consulta 2
--    concentra una parte importante de la facturación total,
--    por lo que conviene asegurar su stock y su disponibilidad.
-- 2. En la Consulta 3 se observa que solo una parte de los clientes
--    volvió a comprar más de una vez, lo que indica una oportunidad
--    para trabajar estrategias de fidelización.
-- 3. En la Consulta 4 hay meses claramente por encima del promedio
--    (probablemente asociados a fechas comerciales fuertes) y otros
--    por debajo, lo que puede usarse para planificar promociones
--    en los meses más flojos.
