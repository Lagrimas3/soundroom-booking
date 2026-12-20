-- ДЗ 6. Выгрузка исходного отчёта 01 из ДЗ 4.
-- Запускайте в psql из папки проекта на обычной базе после импорта.
\set ON_ERROR_STOP on
SET TIME ZONE 'Asia/Vladivostok';
\copy (SELECT e.full_name AS employee, DATE_TRUNC('month', b.starts_at) AS month, COUNT(*) AS bookings_count, SUM(b.total_price) AS total_amount FROM bookings b JOIN employees e ON e.id = b.employee_id WHERE b.starts_at >= TIMESTAMPTZ '2026-11-01 00:00+10' AND b.starts_at < TIMESTAMPTZ '2026-12-01 00:00+10' GROUP BY e.full_name, DATE_TRUNC('month', b.starts_at) HAVING COUNT(*) >= 3 ORDER BY total_amount DESC, employee) TO 'report_01_november.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
