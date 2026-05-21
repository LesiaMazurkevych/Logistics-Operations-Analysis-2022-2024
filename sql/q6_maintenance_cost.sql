-- Q6: Maintenance cost per 1,000 miles by truck

SELECT
    tr.truck_id,
    tk.make,
    tk.model_year,
    SUM(mr.total_cost)            AS total_maintenance_cost,
    SUM(tr.actual_distance_miles) AS total_miles,
    SUM(mr.total_cost) / SUM(tr.actual_distance_miles) * 1000 AS cost_per_1000_miles
FROM logistic.trips AS tr
JOIN logistic.maintenance_records AS mr
    ON mr.truck_id = tr.truck_id
JOIN logistic.trucks AS tk
    ON tk.truck_id = tr.truck_id
WHERE tk.status = 'Active'
GROUP BY tr.truck_id, tk.make, tk.model_year
ORDER BY cost_per_1000_miles DESC
