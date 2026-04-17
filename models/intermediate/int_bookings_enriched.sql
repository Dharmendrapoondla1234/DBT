-- models/intermediate/int_bookings_enriched.sql
-- Silver Layer: Join bookings with listing + host info

WITH bookings AS (
    SELECT * FROM {{ ref('stg_bookings') }}
),

listings AS (
    SELECT * FROM {{ ref('int_listings_enriched') }}
)

SELECT
    b.booking_id,
    b.listing_id,
    b.booking_date,
    b.nights_booked,
    b.booking_amount,
    b.cleaning_fee,
    b.service_fee,
    b.total_amount,
    b.booking_status,

    -- From listings
    l.host_id,
    l.host_name,
    l.is_superhost,
    l.property_type,
    l.room_type,
    l.city,
    l.country,
    l.price_per_night,
    l.price_tier,

    -- Derived metrics
    ROUND(b.total_amount / NULLIF(b.nights_booked, 0), 2)   AS avg_nightly_rate,
    DATE_TRUNC('month', b.booking_date)                      AS booking_month,
    DATE_TRUNC('year',  b.booking_date)                      AS booking_year

FROM bookings b
LEFT JOIN listings l ON b.listing_id = l.listing_id
