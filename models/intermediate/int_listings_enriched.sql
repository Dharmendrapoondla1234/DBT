-- models/intermediate/int_listings_enriched.sql
-- Silver Layer: Join listings with host info, add business logic

WITH listings AS (
    SELECT * FROM {{ ref('stg_listings') }}
),

hosts AS (
    SELECT * FROM {{ ref('stg_hosts') }}
)

SELECT
    l.listing_id,
    l.host_id,
    h.host_name,
    h.is_superhost,
    h.response_rate,
    h.host_since,
    l.property_type,
    l.room_type,
    l.city,
    l.country,
    l.accommodates,
    l.bedrooms,
    l.bathrooms,
    l.price_per_night,

    -- Business logic
    CASE
        WHEN l.price_per_night < 50  THEN 'Budget'
        WHEN l.price_per_night < 150 THEN 'Mid-Range'
        WHEN l.price_per_night < 300 THEN 'Premium'
        ELSE 'Luxury'
    END AS price_tier,

    DATEDIFF('year', h.host_since, CURRENT_DATE()) AS host_experience_years

FROM listings l
LEFT JOIN hosts h ON l.host_id = h.host_id
