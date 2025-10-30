   SELECT
        OS.STOREID,
        SUM(OFACT.REVENUE) AS ACTUALSALES,
    FROM
        {{ ref('orders_stg') }} OS
    JOIN 
        {{ ref('orders_fact') }} OFACT
    ON 
        OS.ORDERID = OFACT.ORDERID
    GROUP BY 1