with filtered_agg as (
  select 
    sale_date,
    product_category,
    sum(revenue) daily_revenue
  from store_sales_raw
  where
    EXTRACT(ISODOW FROM sale_date) NOT IN (6, 7)
  group by
    product_category, sale_date
),
joined as (
  select
    r.product_category,
    r.sale_date,
    h.sale_date ref_date,
    h.daily_revenue
  from filtered_agg r
  join filtered_agg h
  on
    r.product_category = h.product_category and
    h.sale_date <= r.sale_date and
    h.sale_date > (r.sale_date - INTERVAL '7 days')
),
ans as (
  select
    product_category,
    sale_date,
    avg(daily_revenue) as rolling_avg_revenue
  from joined
  group by
    product_category, sale_date
)
select * from ans;
