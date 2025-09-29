with 

source as (

    select * from {{ source('dbt_practice', 'raw_softball_data') }}

),

renamed as (

    select
    TRIM(SPLIT(name, ' ')[OFFSET(0)]) AS first_name,
    TRIM(SPLIT(name, ' ')[SAFE_OFFSET(1)]) AS last_name,  -- SAFE_OFFSET to avoid error if no last name
    PARSE_DATE('%m/%d/%Y', TRIM(date_of_birth)) AS date_of_birth,
    CAST(TRIM(company_id) AS INT64) AS company_id,
    PARSE_DATE('%m/%d/%Y', TRIM(last_active)) AS last_active,
    CAST(TRIM(score) AS INT64) AS score,
    CAST(TRIM(joined_league) AS INT64) AS joined_league,
    TRIM(us_state) AS us_state
    from source

)

select * from renamed
