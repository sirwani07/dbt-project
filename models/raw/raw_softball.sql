{{ config(materialized='table')}}

with raw_softball as (
    select * from dbt_practice.raw_softball_data
)
select * from raw_softball