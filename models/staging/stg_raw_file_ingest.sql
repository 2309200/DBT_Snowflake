{{ config(materialized='view') }}

select
    file_name,
    row_number,
    raw_line
from RAW_FILE_LANDING
