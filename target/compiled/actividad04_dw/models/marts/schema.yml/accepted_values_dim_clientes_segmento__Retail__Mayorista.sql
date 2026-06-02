
    
    

with all_values as (

    select
        segmento as value_field,
        count(*) as n_records

    from DB_VENTAS.STAGING.dim_clientes
    group by segmento

)

select *
from all_values
where value_field not in (
    'Retail','Mayorista'
)


