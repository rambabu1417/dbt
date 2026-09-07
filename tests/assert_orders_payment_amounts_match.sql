with orders as (

    select * from {{ ref('orders') }}

)

select *
from orders
where amount != (
    credit_card_amount
    + coupon_amount
    + bank_transfer_amount
    + gift_card_amount
)
