with customers_mock as (
    select 1 as customer_id, 'Makarena' as first_name, 'Seguel' as last_name
    union all
    select 2 as customer_id, 'Juan' as first_name, 'Perez' as last_name
),

orders_mock as (
    select 1 as order_id, 1 as customer_id, '2026-01-01'::date as order_date, 'completed' as status
    union all
    select 2 as order_id, 1 as customer_id, '2026-01-02'::date as order_date, 'completed' as status
),

customer_orders as (
    select
        customer_id,
        min(order_date) as first_order_date,
        max(order_date) as most_recent_order_date,
        count(order_id) as number_of_orders
    from orders_mock
    group by 1
),

final as (
    select
        customers_mock.customer_id,
        customers_mock.first_name,
        customers_mock.last_name,
        customer_orders.first_order_date,
        customer_orders.most_recent_order_date,
        coalesce(customer_orders.number_of_orders, 0) as number_of_orders
    from customers_mock
    left join customer_orders using (customer_id)
)

select * from final