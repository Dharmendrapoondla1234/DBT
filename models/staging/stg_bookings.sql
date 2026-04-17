 

WITH source AS (
    SELECT * FROM AIRNB.STAGING.BOOKINGS
)

SELECT
    booking_id,
    listing_id,
    CAST(booking_date AS DATE)      AS booking_date,
    nights_booked,
    booking_amount,
    cleaning_fee,
    service_fee,
    (booking_amount + cleaning_fee + service_fee) AS total_amount,
    booking_status,
    CAST(created_at AS TIMESTAMP)   AS created_at
FROM source
