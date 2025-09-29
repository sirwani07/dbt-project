SELECT 
     first_name,
     last_name,  -- SAFE_OFFSET to avoid error if no last name
     date_of_birth,
     soft.company_id,
     last_active,
     score,
     joined_league,
     us_state,
    s.state_abbr AS state,     -- assuming your state_lookup.csv has "state_abbr"
    TRIM(c.name) AS company_name,
    'us_softball' AS sports_league,
    current_timestamp as created_at,
    current_timestamp as updated_at
FROM {{ ref("stg_dbt_practice__raw_softball_data") }} soft
LEFT JOIN {{ ref("companies")}} c 
  ON c.company_id = soft.company_id
LEFT JOIN {{ ref("state_lookup") }} s 
  ON s.state_name = soft.us_state