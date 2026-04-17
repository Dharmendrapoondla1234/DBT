-- models/marts/dim_hosts.sql
-- Gold Layer: Host dimension with performance metrics

WITH hosts AS (
    SELECT * FROM {{ ref('stg_hosts') }}
),

bookings AS (
    SELECT * FROM {{ ref('int_bookings_enriched') }}
),

host_metrics AS (
    SELECT
        host_id,
        COUNT(DISTINCT listing_id)                                      AS total_listings,
        COUNT(DISTINCT booking_id)                                      AS total_bookings,
        SUM(CASE WHEN booking_status = 'confirmed' THEN total_amount ELSE 0 END) AS total_revenue,
        ROUND(AVG(avg_nightly_rate), 2)                                 AS avg_nightly_rate,
        MIN(booking_date)                                               AS first_booking_date,
        MAX(booking_date)                                               AS last_booking_date
    FROM bookings
    GROUP BY host_id
)

SELECT
    h.host_id,
    h.host_name,
    h.host_since,
    h.is_superhost,
    h.response_rate,

    -- Performance
    COALESCE(m.total_listings, 0)       AS total_listings,
    COALESCE(m.total_bookings, 0)       AS total_bookings,
    COALESCE(m.total_revenue, 0)        AS total_revenue,
    m.avg_nightly_rate,
    m.first_booking_date,
    m.last_booking_date,

    DATEDIFF('year', h.host_since, CURRENT_DATE()) AS host_experience_years

FROM hosts h
LEFT JOIN host_metrics m ON h.host_id = m.host_id
