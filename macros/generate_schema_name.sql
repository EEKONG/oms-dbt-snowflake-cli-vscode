{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- set default_schema = target.schema -%}
    {%- if custom_schema_name is none -%}

        {{ default_schema }}

    {%- else -%}

        {{ custom_schema_name | trim }}

    {%- endif -%}

{%- endmacro %}


{%  macro to_celsius(farenheit_column, decimal_places) %}
    ROUND(({{ farenheit_column }} - 32) * 5/9, {{ decimal_places }}) 
{% endmacro %}


{%  macro generate_profit_model(table_name) %}
    Select
    sales_date,
    SUM(quantity_sold * unit_sell_price) as TOTAL_REVENUE,
    SUM(quantity_sold * unit_purchase_cost) as TOTAL_COST,
    SUM(quantity_sold * unit_sell_price) -  SUM(quantity_sold * unit_purchase_cost) as TOTAL_PROFIT
FROM
    {{ source('training', table_name) }}
GROUP BY sales_date
{% endmacro %}

