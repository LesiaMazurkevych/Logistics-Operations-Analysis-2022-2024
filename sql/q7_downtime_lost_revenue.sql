-- Q7: Downtime hours and estimated lost revenue per truck

SELECT
    mr.truck_id,
    SUM(mr.downtime_hours)                                      AS total_downtime_hours,
    SUM(ld.revenue)                                             AS total_revenue,
    SUM(tr.actual_duration_hours)                               AS total_duration_hours,
    SUM(ld.revenue) / SUM(tr.actual_duration_hours)             AS revenue_per_hour,
    SUM(mr.downtime_hours) *
        SUM(ld.revenue) / SUM(tr.actual_duration_hours)         AS estimated_lost_revenue
FROM logistic.maintenance_records AS mr
JOIN logistic.trips AS tr
    ON tr.truck_id = mr.truck_id
JOIN logistic.loads AS ld
    ON ld.load_id = tr.load_id
GROUP BY mr.truck_id
ORDER BY estimated_lost_revenue DESC
