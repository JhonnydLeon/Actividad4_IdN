
  create or replace   view DB_VENTAS.STAGING.fct_ventas
  
  
  
  
  as (
    SELECT
    vd.venta_id,
    vd.cliente_id,
    vd.producto_id,
    vd.fecha,
    vd.cantidad,
    vd.descuento,
    vd.monto_neto,
    DATE_TRUNC('month', vd.fecha) AS mes_venta
FROM DB_VENTAS.STAGING.int_ventas_detalle vd
  );

