USE [DM_TAMBO];
GO

-- ============================================================================
-- 1. CONTEO DE REGISTROS POR TABLA (DIMENSIONES Y TABLA DE HECHOS)
-- ============================================================================
SELECT 'DIM_TIEMPO'   AS Tabla, COUNT(*) AS Registros FROM dbo.DIM_TIEMPO
UNION ALL
SELECT 'DIM_PRODUCTO' AS Tabla, COUNT(*) AS Registros FROM dbo.DIM_PRODUCTO
UNION ALL
SELECT 'DIM_LOCAL'    AS Tabla, COUNT(*) AS Registros FROM dbo.DIM_LOCAL
UNION ALL
SELECT 'DIM_EMPLEADO' AS Tabla, COUNT(*) AS Registros FROM dbo.DIM_EMPLEADO
UNION ALL
SELECT 'DIM_CLIENTE'  AS Tabla, COUNT(*) AS Registros FROM dbo.DIM_CLIENTE
UNION ALL
SELECT 'HECHO_VENTA'  AS Tabla, COUNT(*) AS Registros FROM dbo.HECHO_VENTA;
GO

-- ============================================================================
-- 2. CONTROL DE CALIDAD: INTEGRIDAD REFERENCIAL (0 CLAVES HUÉRFANAS) Y NULOS
-- ============================================================================
SELECT
    SUM(CASE WHEN t.TIEMPO_PK   IS NULL THEN 1 ELSE 0 END) AS Huerfanos_Tiempo,
    SUM(CASE WHEN c.CLIENTE_PK  IS NULL THEN 1 ELSE 0 END) AS Huerfanos_Cliente,
    SUM(CASE WHEN p.PRODUCTO_PK IS NULL THEN 1 ELSE 0 END) AS Huerfanos_Producto,
    SUM(CASE WHEN l.LOCAL_PK    IS NULL THEN 1 ELSE 0 END) AS Huerfanos_Local,
    SUM(CASE WHEN e.EMPLEADO_PK IS NULL THEN 1 ELSE 0 END) AS Huerfanos_Empleado,
    SUM(CASE WHEN h.INGRESO_NETO IS NULL OR h.CANTIDAD <= 0 THEN 1 ELSE 0 END) AS Registros_Invalidos
FROM dbo.HECHO_VENTA h
LEFT JOIN dbo.DIM_TIEMPO   t ON h.TIEMPO_PK   = t.TIEMPO_PK
LEFT JOIN dbo.DIM_CLIENTE  c ON h.CLIENTE_PK  = c.CLIENTE_PK
LEFT JOIN dbo.DIM_PRODUCTO p ON h.PRODUCTO_PK = p.PRODUCTO_PK
LEFT JOIN dbo.DIM_LOCAL    l ON h.LOCAL_PK    = l.LOCAL_PK
LEFT JOIN dbo.DIM_EMPLEADO e ON h.EMPLEADO_PK = e.EMPLEADO_PK;
GO

-- ============================================================================
-- 3. CONCILIACIÓN DE KPIs PRINCIPALES (SQL SERVER VS. POWER BI)
-- ============================================================================
-- KPI-01, KPI-02, KPI-03, KPI-04, KPI-05, KPI-06 y KPI-08
SELECT
    COUNT(*)                                                AS Total_Filas_Hecho,
    COUNT(DISTINCT ID_PEDIDO)                               AS KPI08_Total_Pedidos,
    SUM(CANTIDAD)                                           AS KPI04_Unidades_Vendidas,
    SUM(INGRESO_NETO)                                       AS KPI01_Ingreso_Neto_Total,
    SUM(MARGEN_BRUTO)                                       AS KPI02_Margen_Bruto_Total,
    CAST((SUM(MARGEN_BRUTO) / NULLIF(SUM(INGRESO_NETO), 0)) * 100 AS NUMERIC(10,2)) AS KPI03_Margen_Bruto_Pct,
    SUM(DESCUENTO_APLICADO)                                 AS KPI05_Descuento_Total,
    CAST(SUM(INGRESO_NETO) / NULLIF(COUNT(DISTINCT ID_PEDIDO), 0) AS NUMERIC(10,2)) AS KPI06_Ticket_Promedio
FROM dbo.HECHO_VENTA;
GO

-- KPI-07: Cumplimiento de Meta por Empleado (Top 10)
SELECT TOP 10
    e.ID_EMPLEADO,
    e.NOMBRE_COMPLETO,
    e.CARGO,
    SUM(h.INGRESO_NETO) AS Venta_Lograda,
    e.META_VENTAS,
    CAST((SUM(h.INGRESO_NETO) / NULLIF(e.META_VENTAS, 0)) * 100 AS NUMERIC(10,2)) AS KPI07_Cumplimiento_Pct
FROM dbo.HECHO_VENTA h
INNER JOIN dbo.DIM_EMPLEADO e ON h.EMPLEADO_PK = e.EMPLEADO_PK
GROUP BY e.ID_EMPLEADO, e.NOMBRE_COMPLETO, e.CARGO, e.META_VENTAS
ORDER BY Venta_Lograda DESC;
GO

-- ============================================================================
-- 4. VERIFICACIÓN DE PRUEBA INCREMENTAL END-TO-END (ID_PEDIDO = 99999)
-- ============================================================================
SELECT
    VENTA_PK, ID_PEDIDO, TIEMPO_PK, LOCAL_PK, CLIENTE_PK, EMPLEADO_PK, PRODUCTO_PK,
    CANTIDAD, PRECIO_UNITARIO, INGRESO_NETO, MARGEN_BRUTO
FROM dbo.HECHO_VENTA
WHERE ID_PEDIDO = 99999;
GO