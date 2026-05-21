-- Q1: Top 10 routes by net revenue (revenue - fuel expenses)

SELECT
    ld.route_id,
    SUM(fp_agg.total_fuel) AS fuel_expenses,
    ld.revenue
FROM logistic.trips AS tr
LEFT JOIN logistic.loads AS ld
    ON ld.load_id = tr.load_id
LEFT JOIN (
    SELECT trip_id, SUM(total_cost) AS total_fuel
    FROM logistic.fuel_purchases
    GROUP BY trip_id
) AS fp_agg
    ON fp_agg.trip_id = tr.trip_id
GROUP BY tr.trip_id, ld.route_id, ld.revenue
