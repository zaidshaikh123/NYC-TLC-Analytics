SELECT *
FROM {{ ref('stg_taxi_trips') }}
WHERE rate_code_id IS NULL OR rate_code_id < 1 OR rate_code_id > 6