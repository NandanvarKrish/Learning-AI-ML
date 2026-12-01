USE bike_analytics;

show TABLES;

SELECT * FROM stations;

SELECT * FROM trips;

SELECT t.trip_id, s.zone AS start_zone, t.fee_inr FROM trips t JOIN stations s ON s.name = t.start_station WHERE t.status = 'completed' ORDER BY t.trip_id LIMIT 6;

SELECT sz.zone AS from_zone, ez.zone AS to_zone, COUNT(*) AS trips FROM trips t JOIN stations sz ON sz.name = t.start_station JOIN stations ez ON ez.name = t.end_station WHERE t.status = 'completed' GROUP BY sz.zone, ez.zone ORDER BY trips DESC, from_zone, to_zone LIMIT 6;

SELECT s.zone, COUNT(*) AS rides FROM trips t JOIN stations s ON s.name = t.start_station WHERE t.status = 'completed' GROUP BY s.zone ORDER BY rides DESC, s.zone;

SELECT s.name, COUNT(t.trip_id) AS completed_rides FROM stations s LEFT JOIN trips t ON t.start_station = s.name AND t.status = 'completed' AND t.started_at BETWEEN '2026-07-01' AND '2026-07-01 23:59:59' GROUP BY s.name ORDER BY s.name;

SELECT s.name, COUNT(t.trip_id) AS completed_rides FROM stations s LEFT JOIN trips t ON t.start_station = s.name WHERE t.status = 'completed' AND t.started_at BETWEEN '2026-07-01' AND '2026-07-01 23:59:59' GROUP BY s.name ORDER BY s.name;

SELECT s.name FROM stations s LEFT JOIN trips t ON t.start_station = s.name AND t.started_at BETWEEN '2026-07-01' AND '2026-07-01 23:59:59' WHERE t.trip_id IS NULL ORDER BY s.name;

SELECT COUNT(*) AS rows_after_join FROM trips t JOIN stations s ON s.zone = 'Core';

SELECT sz.zone AS from_zone, ez.zone AS to_zone, COUNT(*) AS trips FROM trips t JOIN stations sz ON sz.name = t.start_station JOIN stations ez ON ez.name = t.end_station WHERE t.status = 'completed' GROUP BY sz.zone, ez.zone ORDER BY trips DESC, from_zone, to_zone LIMIT 3;

SELECT s.name, s.opened, COUNT(t.trip_id) AS departures FROM stations s LEFT JOIN trips t ON t.start_station = s.name WHERE s.opened > '2021-01-01' GROUP BY s.name, s.opened ORDER BY s.opened, s.name;

SELECT s.name FROM stations s LEFT JOIN trips t ON t.start_station = s.name AND t.started_at BETWEEN '2026-07-01' AND '2026-07-01 23:59:59' WHERE t.trip_id IS NULL ORDER BY s.name;

SELECT s.zone, COUNT(*) AS rides, ROUND(SUM(t.fee_inr), 2) AS revenue FROM trips t JOIN stations s ON s.name = t.start_station GROUP BY s.zone ORDER BY revenue DESC, s.zone;