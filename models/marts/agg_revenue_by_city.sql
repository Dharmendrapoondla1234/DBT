-- models/marts/agg_revenue_by_city.sql
-- Gold Layer: Revenue aggregated by city and month

WITH bookings AS (
    SELECT * FROM {{ ref('int_bookings_enriched') }}
)

SELECT
    city,
    country,
    booking_month,
    booking_year,
    COUNT(DISTINCT booking_id)                                              AS total_bookings,
    COUNT(DISTINCT listing_id)                                              AS active_listings,
    COUNT(DISTINCT host_id)                                                 AS active_hosts,
    SUM(nights_booked)                                                      AS total_nights,
    SUM(CASE WHEN booking_status = 'confirmed' THEN total_amount ELSE 0 END) AS confirmed_revenue,
    ROUND(AVG(avg_nightly_rate), 2)                                         AS avg_nightly_rate
FROM bookings
GROUP BY city, country, booking_month, booking_year
ORDER BY booking_year, booking_month, confirmed_revenue DESC
