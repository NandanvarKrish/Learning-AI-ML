SHOW DATABASES;

USE bike_analytics;

SHOW TABLES;

CREATE OR REPLACE VIEW monthly_kpi AS SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, COUNT(*) AS rides, SUM(status = 'completed') AS completed, SUM(status = 'cancelled') AS cancelled, ROUND(100 * SUM(status = 'cancelled') / COUNT(*), 1) AS cancel_pct, ROUND(SUM(fee_inr), 2) AS revenue, ROUND(SUM(fee_inr) / SUM(status = 'completed'), 2) AS revenue_per_completed FROM trips GROUP BY month;;

CREATE OR REPLACE VIEW station_kpi AS SELECT start_station AS station, COUNT(*) AS departures, SUM(status = 'completed') AS completed, SUM(status = 'cancelled') AS cancelled, ROUND(100 * SUM(status = 'cancelled') / COUNT(*), 2) AS cancel_pct, ROUND(SUM(fee_inr), 2) AS revenue FROM trips GROUP BY start_station;

SELECT * FROM monthly_kpi ORDER BY month;

SELECT DATE_FORMAT(started_at, '%Y-%m') AS month, COUNT(DISTINCT DATE(started_at)) AS days, ROUND(COUNT(*) / COUNT(DISTINCT DATE(started_at)), 2) AS rides_per_day FROM trips GROUP BY month ORDER BY month;

SELECT station, revenue, RANK() OVER (ORDER BY revenue DESC) AS rnk, ROUND(100 * revenue / SUM(revenue) OVER (), 1) AS share_pct FROM station_kpi ORDER BY rnk, station;

SELECT station, cancel_pct FROM station_kpi WHERE cancel_pct > (SELECT ROUND(100 * SUM(cancelled) / SUM(departures), 2) FROM station_kpi) ORDER BY cancel_pct DESC, station;

SELECT bike_type, ROUND(100 * SUM(status = 'cancelled') / COUNT(*), 2) AS cancel_pct FROM trips GROUP BY bike_type ORDER BY bike_type;

SELECT bike_id, SUM(minutes) AS riding_minutes FROM trips WHERE status = 'completed' GROUP BY bike_id ORDER BY riding_minutes DESC, bike_id LIMIT 3;

SELECT sz.zone AS from_zone, ez.zone AS to_zone, COUNT(*) AS trips FROM trips t JOIN stations sz ON sz.name = t.start_station JOIN stations ez ON ez.name = t.end_station WHERE t.status = 'completed' GROUP BY sz.zone, ez.zone ORDER BY trips DESC, from_zone, to_zone LIMIT 3;

SELECT station, completed FROM station_kpi ORDER BY completed DESC, station LIMIT 3;

SELECT SUM(departures) AS total, SUM(completed) + SUM(cancelled) AS accounted FROM station_kpi;

SELECT month, rides, cancel_pct, revenue_per_completed FROM monthly_kpi ORDER BY month;

SELECT ROUND(SUM(revenue), 2) AS station_total, (SELECT ROUND(SUM(fee_inr), 2) FROM trips) AS trip_total FROM station_kpi;

SELECT station, cancel_pct FROM station_kpi WHERE cancel_pct > (SELECT ROUND(100 * SUM(cancelled) / SUM(departures), 2) FROM station_kpi) ORDER BY cancel_pct DESC, station;

SELECT COUNT(*) AS overlapping_rides FROM (SELECT started_at, LAG(DATE_ADD(started_at, INTERVAL minutes MINUTE)) OVER (PARTITION BY bike_id ORDER BY started_at, trip_id) AS prev_end FROM trips) x WHERE started_at < prev_end;