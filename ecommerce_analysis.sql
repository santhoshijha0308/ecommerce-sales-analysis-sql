use ecommerce;

-- Query 1: Total revenue
select round(sum(price),2)
as total_revenue
from order_items;

-- Query 2: Top 10 states by customers
select customer_state,
count(*) as total_customers
from customer
group by customer_state
order by total_customers desc
limit 10;

-- Query 3: monthly revenue
select left(o.order_purchase_timestamp, 7)
as order_month,
round(sum(oi.price), 2) as monthly_revenue
from orders o
join order_items oi on o.order_id = oi.order_id
group by order_month
order by order_month;

-- Query 3b: Best month by revenue
select left(o.order_purchase_timestamp, 7)
as order_month,
round(sum(oi.price), 2) as monthly_revenue
from orders o
join order_items oi on o.order_id = oi.order_id
group by order_month
order by monthly_revenue desc
limit 3;

-- Query 4: Top 10 products by revenue
select product_id,
count(*) as units_sold,
round(sum(price), 2) as total_revenue
from order_items
group by product_id
order by total_revenue desc
limit 10;

-- Query 5: Top 10 states by revenue
select c.customer_state,
count(distinct o.order_id) as total_orders,
round(sum(oi.price),2) as total_revenue
from customer c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
group by c.customer_state
order by total_revenue desc
limit 10;

-- Query 6a: Check duplicate orders
select order_id, count(*) as cnt
from orders
group by order_id
having count(*) > 1;

-- Query 6b: Check missing delivery dates
select count(*) as missing_delivery_date
from orders
where order_delivered_customer_date is null
or order_delivered_customer_date = '';

-- Query 6c: Check zero or negative prices
select count(*) as bad_prices
from order_items
where price <= 0;