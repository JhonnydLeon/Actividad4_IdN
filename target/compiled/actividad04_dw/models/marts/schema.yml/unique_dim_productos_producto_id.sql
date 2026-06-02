
    
    

select
    producto_id as unique_field,
    count(*) as n_records

from DB_VENTAS.STAGING.dim_productos
where producto_id is not null
group by producto_id
having count(*) > 1


