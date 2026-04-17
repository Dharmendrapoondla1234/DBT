-- models/staging/stg_listings.sql
-- Bronze Layer: Raw source data with light cleaning only

WITH source AS (
    SELECT * FROM AIRNB.STAGING.LISTINGS
)

SELECT
    listing_id,
    host_id,
    property_type,
    room_type,
    city,
    country,
    accommodates,
    bedrooms,
    bathrooms,
    price_per_night,
    CAST(created_at AS TIMESTAMP)   AS created_at
FROM source
