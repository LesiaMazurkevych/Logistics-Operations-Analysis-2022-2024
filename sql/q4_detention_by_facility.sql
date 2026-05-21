-- Q4: Average detention time by facility and city

SELECT
    facility_id,
    location_city,
    location_state,
    AVG(detention_minutes) AS avg_detention,
    COUNT(*)               AS visits
FROM logistic.delivery_events
GROUP BY facility_id, location_city, location_state
ORDER BY avg_detention DESC
