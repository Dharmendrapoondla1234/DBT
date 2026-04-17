-- models/marts/dim_listings.sql
-- Gold Layer: Listing dimension with performance metrics

WITH listings AS (
    SELECT * FROM {{ ref('int_listings_enriched') }}
),

bookings AS (
    SELECT * FROM {{ ref('int_bookings_enriched') }}
),

listing_metrics AS (
    SELECT
        listing_id,
        COUNT(DISTINCT booking_id)                                          AS total_bookings,
        SUM(nights_booked)                                                  AS total_nights_booked,
        SUM(CASE WHEN booking_status = 'confirmed' THEN total_amount ELSE 0 END) AS total_revenue,
        ROUND(AVG(avg_nightly_rate), 2)                                     AS avg_nightly_rate,
        COUNT(CASE WHEN booking_status = 'confirmed' THEN 1 END) * 100.0
            / NULLIF(COUNT(*), 0)                                           AS confirmation_rate
    FROM bookings
    GROUP BY listing_id
)

SELECT
    l.listing_id,
    l.host_id,
    l.host_name,
    l.is_superhost,
    l.property_type,
    l.room_type,
    l.city,
    l.country,
    l.accommodates,
    l.bedrooms,
    l.bathrooms,
    l.price_per_night,
    l.price_tier,
    l.host_experience_years,

    -- Performance
    COALESCE(m.total_bookings, 0)       AS total_bookings,
    COALESCE(m.total_nights_booked, 0)  AS total_nights_booked,
    COALESCE(m.total_revenue, 0)        AS total_revenue,
    m.avg_nightly_rate,
    ROUND(m.confirmation_rate, 2)       AS confirmation_rate

FROM listings l
LEFT JOIN listing_metrics m ON l.listing_id = m.listing_id
