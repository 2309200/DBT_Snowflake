{{ config(materialized='view') }}

with data_rows as (

    select
        file_name,
        row_number,
        raw_line
    from {{ ref('stg_detect_header_row') }}
    where is_header_row = 0

),

exploded as (

    select
        file_name,
        row_number,
        index + 1        as column_position,
        value::string   as column_value
    from data_rows,
         lateral flatten(input => split(raw_line, ','))

)

select *
from exploded
order by file_name, row_number, column_position
