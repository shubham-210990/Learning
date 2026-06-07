{% macro no_null_in_column(model)%}
    select * from {{ model }} where
    {% for col in adapter.get_columns_in_relation(model)%}
        {{col.column}} IS NULL OR
    {% endfor %}
    FALSE    
{% endmacro %}
