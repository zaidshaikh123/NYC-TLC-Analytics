-- need to add stddev_fpm in the main select query before running this test on mart_trip_anomalies_statistical
SELECT *
FROM {{ ref('mart_trip_anomalies_statistical') }}
WHERE (fare_per_mile IS NOT NULL) AND fare_per_mile_zscore IS NULL