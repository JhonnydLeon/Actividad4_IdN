
  create or replace   view DB_VENTAS.STAGING.dim_productos
  
  
  
  
  as (
    SELECT
    producto_id,
    nombre_producto,
    categoria,
    precio_unitario
FROM DB_VENTAS.STAGING.stg_productos
  );

