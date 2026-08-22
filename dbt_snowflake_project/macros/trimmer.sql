{%macro trimmer(column_name, node)%}/* node is builtin thing*/
    {{col_name | trim | upper}}
{%endmacro%}