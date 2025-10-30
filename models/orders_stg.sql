SELECT
    ORDERID,
    ORDERDATE,
    CUSTOMERID,
    EMPLOYEEID,
    STOREID,
    STATUS AS STATUS_CD,
    CASE
        WHEN STATUS = 01 THEN 'In Progress'
        WHEN STATUS = 02 THEN 'Completed'
        WHEN STATUS = 03 THEN 'Cancelled'
    END AS STATUS_DESCR,
    UPDATED_AT
FROM
    {{ source('landing', 'ordr') }}