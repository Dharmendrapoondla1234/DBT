-- models/marts/fct_bookings.sql
-- Gold Layer: Core fact table for all booking transactions

WITH bookings AS (
    SELECT * FROM {{ ref('int_bookings_enriched') }}
)

SELECT
    booking_id,
    listing_id,
    host_id,
    booking_date,
    booking_month,
    booking_year,
    nights_booked,
    booking_amount,
    cleaning_fee,
    service_fee,
    total_amount,
    avg_nightly_rate,
    booking_status,
    city,
    country,
    property_type,
    room_type,
    price_tier,
    is_superhost
FROM bookings
