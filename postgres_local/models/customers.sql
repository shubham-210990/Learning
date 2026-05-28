with customers_raw as (
    select
        customer_id,
        gender,
        annual_income,
        profession

    from {{ source('customer_raw','customers') }}

    where lower(gender)='male'

    order by annual_income desc

    limit 50
)
select * from customers_raw
