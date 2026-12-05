SHOW DATABASES;

USE bike_analytics;

SHOW TABLES;

SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, COUNT(*) AS rides, SUM(status = 'cancelled') AS cancelled, ROUND(100 * SUM(status = 'cancelled') / COUNT(*), 1) AS cancel_pct, ROUND(SUM(fee_inr) / SUM(status = 'completed'), 2) AS revenue_per_completed_ride FROM trips GROUP BY month ORDER BY month;

WITH m AS (SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, SUM(fee_inr) AS revenue FROM trips GROUP BY month) SELECT month, ROUND(revenue, 2) AS revenue, ROUND(100 * (revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month), 1) AS mom_pct FROM m ORDER BY month;

SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, ROUND(SUM(fee_inr) / COUNT(DISTINCT DATE(started_at)), 2) AS revenue_per_day FROM trips GROUP BY month ORDER BY month;

SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, ROUND(100 * SUM(bike_type = 'electric') / COUNT(*), 1) AS electric_pct FROM trips GROUP BY month ORDER BY month;

SELECT bike_id, SUM(minutes) AS riding_minutes FROM trips WHERE status = 'completed' GROUP BY bike_id ORDER BY riding_minutes DESC, bike_id LIMIT 5;

SELECT COUNT(*) AS fare_rule_exceptions FROM trips WHERE status = 'completed' AND ((bike_type = 'classic' AND fee_inr <> 10 + 1.5 * minutes) OR (bike_type = 'electric' AND fee_inr <> 15 + 2 * minutes));

SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, ROUND(SUM(fee_inr), 2) AS revenue FROM trips GROUP BY month ORDER BY revenue DESC LIMIT 1;

SELECT bike_type, ROUND(100 * SUM(status = 'cancelled') / COUNT(*), 2) AS cancel_pct FROM trips GROUP BY bike_type ORDER BY bike_type;

SELECT bike_id, SUM(minutes) AS riding_minutes FROM trips WHERE status = 'completed' GROUP BY bike_id ORDER BY riding_minutes DESC, bike_id LIMIT 5;

SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, ROUND(SUM(fee_inr) / SUM(status = 'completed'), 2) AS revenue_per_completed_ride FROM trips GROUP BY month ORDER BY month;