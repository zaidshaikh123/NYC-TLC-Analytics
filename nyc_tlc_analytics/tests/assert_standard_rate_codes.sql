WITH hpd AS (SELECT SUM(trip_count) AS total_trip_count FROM {{ ref('mart_hourly_pricing_dynamics') }}),

trips AS (SELECT COUNT(*) AS trip_count FROM {{ ref('fct_trips') }} WHERE is_efficiency_eligible IS TRUE)

SELECT total_trip_count, trip_count
FROM hpd CROSS JOIN trips
WHERE COALESCE(total_trip_count,0) != trip_count