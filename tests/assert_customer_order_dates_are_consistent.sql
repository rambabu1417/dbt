with customers as (

    select * from {{ ref('customers') }}

)

select *
from customers
where
    first_order > most_recent_order
    or (
        coalesce(number_of_orders, 0) = 0
        and (first_order is not null or most_recent_order is not null)
    )
    or (
        coalesce(number_of_orders, 0) > 0
        and (first_order is null or most_recent_order is null)
    )
