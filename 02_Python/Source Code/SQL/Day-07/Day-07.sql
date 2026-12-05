SHOW DATABASES;

USE bike_analytics;

SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, COUNT(*) AS rides FROM trips GROUP BY month ORDER BY month;

SELECT COUNT(*) AS september_rides FROM trips WHERE started_at BETWEEN '2026-09-01' AND '2026-09-30';

SELECT COUNT(*) AS september_rides FROM trips WHERE started_at >= '2026-09-01' AND started_at < '2026-10-01';

SELECT DAYNAME(started_at) AS weekday, COUNT(*) AS rides FROM trips GROUP BY DAYOFWEEK(started_at), DAYNAME(started_at) ORDER BY DAYOFWEEK(started_at);

SELECT COUNT(*) AS weekend_rides FROM trips WHERE DAYOFWEEK(started_at) IN (1, 7);

SELECT HOUR(started_at) AS hour_of_day, COUNT(*) AS rides FROM trips GROUP BY HOUR(started_at) ORDER BY rides DESC, hour_of_day LIMIT 5;

SELECT COUNT(*) AS mismatches FROM trips WHERE TIMESTAMPDIFF(MINUTE, started_at, DATE_ADD(started_at, INTERVAL minutes MINUTE)) <> minutes;

SELECT start_station, DATEDIFF('2026-10-31', MAX(started_at)) AS days_since_last FROM trips GROUP BY start_station ORDER BY days_since_last, start_station;

SELECT ROUND(100 * SUM(DAYOFWEEK(started_at) IN (1, 7)) / COUNT(*), 1) AS weekend_share_pct FROM trips;

SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, COUNT(*) AS rides, MAX(DATE(started_at)) AS last_day_with_data FROM trips GROUP BY month ORDER BY month;

SELECT COUNT(*) AS september_rides FROM trips WHERE started_at >= '2026-09-01' AND started_at < '2026-10-01';

SELECT HOUR(started_at) AS hour_of_day, COUNT(*) AS rides FROM trips GROUP BY HOUR(started_at) ORDER BY rides DESC, hour_of_day LIMIT 3;

