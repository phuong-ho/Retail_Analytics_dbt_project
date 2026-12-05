
{% macro rounding(column_name, scale=2) %}

    ROUND(
        ({{ column_name }})::NUMERIC,
        {{ scale }}
    )

{% endmacro %}
