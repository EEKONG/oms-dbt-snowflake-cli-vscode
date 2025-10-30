    SELECT
        OS.STOREID,
        SUM(OFACT.REVENUE) AS ACTUALSALES,
        ST.SALESTARGET
    FROM
        {{ ref('orders_stg') }} OS
    JOIN 
        {{ ref('orders_fact') }} OFACT
    ON 
        OS.ORDERID = OFACT.ORDERID
    JOIN 
        {{ ref('salestarget') }} ST
    ON 
        ST.STOREID = OS.STOREID
    GROUP BY 1, 3
    ORDER BY ST.SALESTARGET DESC