-- Q3: Top and bottom drivers by average on-time delivery rate

SELECT
    mt.driver_id,
    dr.first_name,
    dr.last_name,
    AVG(mt.on_time_delivery_rate) AS avg_on_time_rate,
    SUM(mt.trips_completed)       AS total_trips
FROM logistic.driver_monthly_metrics AS mt
LEFT JOIN logistic.drivers AS dr
    ON mt.driver_id = dr.driver_id
GROUP BY mt.driver_id, dr.first_name, dr.last_name
HAVING total_trips >= 10
ORDER BY avg_on_time_rate DESC
