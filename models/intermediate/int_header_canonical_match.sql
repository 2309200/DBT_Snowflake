{{ config(materialized='view') }}

select
    h.file_name,
    h.column_position,
    h.raw_header,
    h.normalized_header,
    m.canonical_column
from {{ ref('stg_normalized_headers') }} h
left join {{ ref('header_canonical_mapping') }} m
  on h.normalized_header = m.normalized_header
