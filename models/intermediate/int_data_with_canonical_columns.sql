{{ config(materialized='view') }}

select
    d.file_name,
    d.row_number,
    h.canonical_column,
    d.column_value
from {{ ref('stg_exploded_data_rows') }} d
left join {{ ref('int_header_canonical_match') }} h
  on d.file_name = h.file_name
 and d.column_position = h.column_position
where h.canonical_column is not null
