
  create or replace   view DB_VENTAS.STAGING.stg_productos
  
  
  
  
  as (
    WITH source AS (
    SELECT * FROM DB_VENTAS.RAW.raw_productos
)
SELECT
    producto_id,
    TRIM(nombre)    AS nombre_producto,
    TRIM(categoria) AS categoria,
    precio_unitario
FROM source
WHERE producto_id IS NOT NULL
  );

