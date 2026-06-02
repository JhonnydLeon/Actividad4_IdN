
  create or replace   view DB_VENTAS.STAGING.dim_clientes
  
  
  
  
  as (
    SELECT
    cliente_id,
    nombre_cliente,
    ciudad,
    segmento
FROM DB_VENTAS.STAGING.stg_clientes
  );

