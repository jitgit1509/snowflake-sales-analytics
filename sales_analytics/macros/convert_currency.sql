{%  macro convert_to_inr(column_name, exchange_rate = 83.5) %}
    round({{column_name}} * {{exchange_rate}}, 2)
{% endmacro %}