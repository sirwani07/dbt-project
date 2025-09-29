Select *
From {{ ref("stage_softball")}}
where Extract(YEAR from date_of_birth) >= joined_league
