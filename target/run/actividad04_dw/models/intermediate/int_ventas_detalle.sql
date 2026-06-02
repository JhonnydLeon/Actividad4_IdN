
  create or replace   view DB_VENTAS.STAGING.int_ventas_detalle
  
  
  
  
  as (
    WITH ventas AS (
    SELECT * FROM DB_VENTAS.STAGING.stg_ventas
),
productos AS (
    SELECT * FROM DB_VENTAS.STAGING.stg_productos
)
SELECT
    v.venta_id,
    v.cliente_id,
    v.producto_id,
    v.cantidad,
    v.fecha,
    v.descuento,
    p.nombre_producto,
    p.categoria,
    p.precio_unitario,
    COALESCE(ROUND(v.cantidad * p.precio_unitario * (1 - COALESCE(v.descuento, 0)), 2), 0) AS monto_neto
FROM ventas v
LEFT JOIN productos p ON v.producto_id = p.producto_id
  );

