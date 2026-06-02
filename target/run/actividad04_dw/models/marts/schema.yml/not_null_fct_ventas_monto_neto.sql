
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select monto_neto
from DB_VENTAS.STAGING.fct_ventas
where monto_neto is null



  
  
      
    ) dbt_internal_test