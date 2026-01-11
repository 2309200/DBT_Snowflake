{{ config(materialized='view') }}

with header_rows as (

    select
        file_name,
        raw_line
    from {{ ref('stg_detect_header_row') }}
    where is_header_row = 1

),

exploded as (

    select
        file_name,
        index + 1        as column_position,
        value::string   as raw_header
    from header_rows,
         lateral flatten(input => split(raw_line, ','))

)

select
    file_name,
    column_position,
    raw_header,
    lower(
        regexp_replace(raw_header, '[^a-zA-Z0-9]', '')
    ) as normalized_header
from exploded
where raw_header is not null
  and raw_header <> ''
order by file_name, column_position
