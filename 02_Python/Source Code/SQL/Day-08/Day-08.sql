SHOW DATABASES;

USE bike_analytics;

SELECT start_station, ROUND(SUM(fee_inr), 2) AS revenue, RANK() OVER (ORDER BY SUM(fee_inr) DESC) AS rnk, DENSE_RANK() OVER (ORDER BY SUM(fee_inr) DESC) AS dense_rnk FROM trips GROUP BY start_station ORDER BY rnk, start_station;

SELECT start_station, ROUND(100 * SUM(fee_inr) / SUM(SUM(fee_inr)) OVER (), 1) AS share_pct FROM trips GROUP BY start_station ORDER BY share_pct DESC, start_station;

WITH daily AS (SELECT DATE(started_at) AS day, SUM(fee_inr) AS revenue FROM trips WHERE status = 'completed' GROUP BY DATE(started_at)) SELECT day, ROUND(revenue, 2) AS revenue, ROUND(SUM(revenue) OVER (ORDER BY day), 2) AS running_total FROM daily ORDER BY day LIMIT 7;

WITH d AS (SELECT DATE(started_at) AS day, COUNT(*) AS n FROM trips WHERE status = 'completed' GROUP BY DATE(started_at)) SELECT day, n, ROUND(AVG(n) OVER (ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS ma7 FROM d ORDER BY day LIMIT 10;

WITH ranked AS (SELECT trip_id, bike_type, minutes, ROW_NUMBER() OVER (PARTITION BY bike_type ORDER BY minutes DESC, trip_id) AS rn FROM trips WHERE status = 'completed') SELECT bike_type, trip_id, minutes FROM ranked WHERE rn <= 2 ORDER BY bike_type, rn;

WITH g AS (SELECT trip_id, bike_id, started_at, LAG(DATE_ADD(started_at, INTERVAL minutes MINUTE)) OVER (PARTITION BY bike_id ORDER BY started_at, trip_id) AS prev_end FROM trips) SELECT COUNT(*) AS rides_starting_before_previous_end FROM g WHERE started_at < prev_end;

SELECT start_station, ROUND(SUM(fee_inr), 2) AS revenue, RANK() OVER (ORDER BY SUM(fee_inr) DESC) AS rnk, ROUND(100 * SUM(fee_inr) / SUM(SUM(fee_inr)) OVER (), 1) AS share_pct FROM trips GROUP BY start_station ORDER BY rnk, start_station;

WITH daily AS (SELECT DATE(started_at) AS day, SUM(fee_inr) AS revenue FROM trips WHERE status = 'completed' GROUP BY DATE(started_at)) SELECT ROUND(SUM(revenue) OVER (ORDER BY day), 2) AS running_total FROM daily WHERE day = '2026-07-07';

WITH ranked AS (SELECT trip_id, bike_type, minutes, ROW_NUMBER() OVER (PARTITION BY bike_type ORDER BY minutes DESC, trip_id) AS rn FROM trips WHERE status = 'completed') SELECT bike_type, trip_id, minutes FROM ranked WHERE rn <= 2 ORDER BY bike_type, rn;

WITH g AS (SELECT trip_id, bike_id, started_at, LAG(DATE_ADD(started_at, INTERVAL minutes MINUTE)) OVER (PARTITION BY bike_id ORDER BY started_at, trip_id) AS prev_end FROM trips) SELECT trip_id, bike_id, started_at, prev_end FROM g WHERE started_at < prev_end ORDER BY bike_id, started_at LIMIT 5;