-- ДЗ 6. Индекс для исходного отчёта 01 из dz4_reports.sql.
-- Запускайте на тестовой копии soundroom_big после dz6_scale.sql.
-- Индекс создаётся в транзакции и не остаётся после проверки.
\set ON_ERROR_STOP on
BEGIN;
SET LOCAL TIME ZONE 'Asia/Vladivostok';

-- До индекса.
EXPLAIN (ANALYZE, BUFFERS, TIMING OFF)
SELECT e.full_name AS employee,
       DATE_TRUNC('month', b.starts_at) AS month,
       COUNT(*) AS bookings_count,
       SUM(b.total_price) AS total_amount
FROM bookings b
JOIN employees e ON e.id = b.employee_id
WHERE b.starts_at >= TIMESTAMPTZ '2026-11-01 00:00+10'
  AND b.starts_at <  TIMESTAMPTZ '2026-12-01 00:00+10'
GROUP BY e.full_name, DATE_TRUNC('month', b.starts_at)
HAVING COUNT(*) >= 3
ORDER BY total_amount DESC, employee;

CREATE INDEX bookings_dz6_starts_at_idx ON bookings (starts_at);
ANALYZE bookings;

-- После индекса: тот же отчёт, фильтр, группировка и HAVING.
EXPLAIN (ANALYZE, BUFFERS, TIMING OFF)
SELECT e.full_name AS employee,
       DATE_TRUNC('month', b.starts_at) AS month,
       COUNT(*) AS bookings_count,
       SUM(b.total_price) AS total_amount
FROM bookings b
JOIN employees e ON e.id = b.employee_id
WHERE b.starts_at >= TIMESTAMPTZ '2026-11-01 00:00+10'
  AND b.starts_at <  TIMESTAMPTZ '2026-12-01 00:00+10'
GROUP BY e.full_name, DATE_TRUNC('month', b.starts_at)
HAVING COUNT(*) >= 3
ORDER BY total_amount DESC, employee;

ROLLBACK;
