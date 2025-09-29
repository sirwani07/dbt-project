SELECT 
    TRIM(SPLIT(soft.name, ' ')[OFFSET(0)]) AS first_name,
    TRIM(SPLIT(soft.name, ' ')[SAFE_OFFSET(1)]) AS last_name,  -- SAFE_OFFSET to avoid error if no last name
    PARSE_DATE('%m/%d/%Y', TRIM(date_of_birth)) AS date_of_birth,
    CAST(TRIM(company_id) AS INT64) AS company_id,
    PARSE_DATE('%m/%d/%Y', TRIM(last_active)) AS last_active,
    CAST(TRIM(score) AS INT64) AS score,
    CAST(TRIM(joined_league) AS INT64) AS joined_league,
    TRIM(us_state) AS us_state,
    s.state_abbr AS state,     -- assuming your state_lookup.csv has "state_abbr"
    TRIM(c.name) AS company_name,
    'us_softball' AS sports_league,
    current_timestamp as created_at,
    current_timestamp as updated_at
FROM {{ ref("raw_softball") }} soft
LEFT JOIN {{ ref("companies")}} c 
  ON c.id = CAST(TRIM(soft.company_id) AS INT64)
LEFT JOIN {{ ref("state_lookup") }} s 
  ON s.state_name = TRIM(soft.us_state)