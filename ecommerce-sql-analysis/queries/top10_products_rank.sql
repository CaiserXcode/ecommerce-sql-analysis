with cte_1 as(select p.product_name as product, sum(p.price * oi.quantity) as total_revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_name
limit 10
)
select product, total_revenue, rank() over(order by total_revenue desc) as revenue_rank
from cte_1
order by total_revenue desc;
