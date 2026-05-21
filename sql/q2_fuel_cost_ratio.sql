-- Q2: Fuel cost as % of revenue per route

SELECT
    route_id,
    SUM(total_fuel)    AS total_fuel_expenses,
    SUM(revenue)       AS total_revenue,
    SUM(total_fuel) / SUM(revenue) * 100 AS fuel_pct
FROM (
    SELECT
        ld.route_id,
        fp_agg.total_fuel,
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
    WHERE fp_agg.total_fuel IS NOT NULL
) AS trip_data
GROUP BY route_id
ORDER BY fuel_pct DESC
