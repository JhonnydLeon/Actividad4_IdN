
    
    

select
    venta_id as unique_field,
    count(*) as n_records

from DB_VENTAS.STAGING.fct_ventas
where venta_id is not null
group by venta_id
having count(*) > 1


