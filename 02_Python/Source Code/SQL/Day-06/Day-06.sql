SHOW DATABASES;

USE bike_analytics;

SHOW TABLES;

SELECT trip_id, minutes FROM trips WHERE status = 'completed' AND minutes > (SELECT AVG(minutes) FROM trips WHERE status = 'completed') ORDER BY minutes DESC, trip_id LIMIT 5;

SELECT s.name FROM stations s WHERE EXISTS (SELECT 1 FROM trips t WHERE t.start_station = s.name AND t.status = 'cancelled') ORDER BY s.name;

SELECT s.name FROM stations s WHERE NOT EXISTS (SELECT 1 FROM trips t WHERE t.end_station = s.name AND t.status = 'completed' AND t.started_at BETWEEN '2026-07-01' AND '2026-07-01 23:59:59') ORDER BY s.name;

SELECT bike_id, COUNT(*) AS trips FROM trips GROUP BY bike_id HAVING COUNT(*) > (SELECT COUNT(*) / COUNT(DISTINCT bike_id) FROM trips) ORDER BY trips DESC, bike_id;

WITH st AS (SELECT start_station AS station, COUNT(*) AS trips, SUM(status = 'cancelled') AS cancelled FROM trips GROUP BY start_station) SELECT station, trips, cancelled, ROUND(100 * cancelled / trips, 1) AS cancel_pct FROM st ORDER BY cancel_pct DESC, station;

WITH per AS (SELECT start_station, COUNT(*) AS n FROM trips WHERE status = 'completed' GROUP BY start_station) SELECT start_station, n FROM per WHERE n = (SELECT MAX(n) FROM per) ORDER BY start_station;

WITH st AS (SELECT start_station AS station, COUNT(*) AS trips, SUM(status = 'cancelled') AS cancelled FROM trips GROUP BY start_station) SELECT station, ROUND(100 * cancelled / trips, 2) AS pct FROM st WHERE 100 * cancelled / trips > (SELECT 100 * SUM(status = 'cancelled') / COUNT(*) FROM trips) ORDER BY pct DESC, station;

WITH st AS (SELECT start_station AS station, COUNT(*) AS trips, SUM(status = 'cancelled') AS cancelled FROM trips GROUP BY start_station) SELECT station, ROUND(100 * cancelled / trips, 2) AS pct FROM st WHERE 100 * cancelled / trips > (SELECT 100 * SUM(status = 'cancelled') / COUNT(*) FROM trips) ORDER BY pct DESC, station;

SELECT COUNT(*) AS premium_rides FROM trips WHERE status = 'completed' AND fee_inr > (SELECT AVG(fee_inr) FROM trips WHERE status = 'completed');

SELECT s.name FROM stations s WHERE NOT EXISTS (SELECT 1 FROM trips t WHERE t.end_station = s.name AND t.status = 'completed' AND t.started_at BETWEEN '2026-07-01' AND '2026-07-01 23:59:59') ORDER BY s.name;

SELECT bike_id, COUNT(*) AS trips FROM trips GROUP BY bike_id HAVING COUNT(*) > (SELECT COUNT(*) / COUNT(DISTINCT bike_id) FROM trips) ORDER BY trips DESC, bike_id;

