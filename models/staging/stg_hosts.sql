-- models/staging/stg_hosts.sql
-- Bronze Layer: Raw source data with light cleaning only

WITH source AS (
    SELECT * FROM AIRNB.STAGING.HOSTS
)

SELECT
    host_id,
    host_name,
    CAST(host_since AS DATE)        AS host_since,
    is_superhost,
    response_rate,
    CAST(created_at AS TIMESTAMP)   AS created_at
FROM source
