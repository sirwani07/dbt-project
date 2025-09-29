{{ config(materialized='table')}}

with raw_golfclub as (
    select * from dbt_practice.raw_unity_golf_club
)
select * from raw_golfclub