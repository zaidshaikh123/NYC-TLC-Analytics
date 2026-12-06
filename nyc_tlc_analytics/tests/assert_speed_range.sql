SELECT *
FROM {{ ref('interim_trips_enriched') }}
WHERE is_efficiency_eligible IS true AND (speed_mph < 0 OR speed_mph > 60)