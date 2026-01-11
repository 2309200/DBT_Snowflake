with base as (

    select
        file_name,
        row_number,
        raw_line
    from {{ ref('stg_raw_file_ingest') }}

),

ranked as (

    select
        file_name,
        row_number,
        raw_line,

        row_number() over (
            partition by file_name
            order by row_number
        ) as row_rank_in_file

    from base

)

select
    file_name,
    row_number,
    raw_line,

    case
        when row_rank_in_file = 1 then 1
        else 0
    end as is_header_row

from ranked
