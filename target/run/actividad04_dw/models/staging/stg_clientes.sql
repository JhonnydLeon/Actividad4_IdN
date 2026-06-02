
  create or replace   view DB_VENTAS.STAGING.stg_clientes
  
  
  
  
  as (
    WITH source AS (
    SELECT * FROM DB_VENTAS.RAW.raw_clientes
)
SELECT
    cliente_id,
    TRIM(nombre)   AS nombre_cliente,
    TRIM(ciudad)   AS ciudad,
    TRIM(segmento) AS segmento
FROM source
WHERE cliente_id IS NOT NULL
  );

