{{ config(materialized='table')}}

with raw_golfclub as (
    select * from {{ source('dbt_practice', 'raw_unity_golfclub_data') }}
)
select * from raw_golfclub