{{ config(materialized='table') }}

select
    file_name,
    row_number,

    max(case when canonical_column = 'first_name' then column_value end) as first_name,
    max(case when canonical_column = 'last_name' then column_value end) as last_name,
    max(case when canonical_column = 'gender' then column_value end) as gender,
    max(case when canonical_column = 'email' then column_value end) as email,
    max(case when canonical_column = 'dob' then column_value end) as dob,
    max(case when canonical_column = 'address' then column_value end) as address,
    max(case when canonical_column = 'city' then column_value end) as city,
    max(case when canonical_column = 'state' then column_value end) as state,
    max(case when canonical_column = 'country' then column_value end) as country,
    max(case when canonical_column = 'postal_code' then column_value end) as postal_code

from {{ ref('int_data_with_canonical_columns') }}
group by file_name, row_number
