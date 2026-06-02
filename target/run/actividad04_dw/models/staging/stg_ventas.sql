
  create or replace   view DB_VENTAS.STAGING.stg_ventas
  
  
  
  
  as (
    WITH source AS (
    SELECT * FROM DB_VENTAS.RAW.raw_ventas
)
SELECT
    venta_id,
    cliente_id,
    producto_id,
    cantidad,
    fecha,
    descuento
FROM source
WHERE venta_id IS NOT NULL
  );

