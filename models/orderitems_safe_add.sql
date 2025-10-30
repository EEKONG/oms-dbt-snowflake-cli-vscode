select
    productid,
    {{ dbt_utils.safe_add(['sum(quantity)', 'sum(unitprice)']) }} as Total
FROM
    {{ ref('orders_uniq') }}
GROUP BY productid
ORDER BY productid 
