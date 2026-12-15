-- ДЗ 6. Увеличение тестового набора на копии базы soundroom_big.
-- Выполняется на копии: CREATE DATABASE soundroom_big TEMPLATE soundroom;
-- Добавляет 100 000 броней за 2024–2027 годы (внешние ключи ссылаются
-- на существующие строки clients 1–20, rooms 1–4, employees 1–3).

INSERT INTO bookings (client_id, room_id, employee_id, starts_at, ends_at, status, total_price)
SELECT
    1 + (s.id % 20)                              AS client_id,
    1 + (s.id % 4)                               AS room_id,
    1 + (s.id % 3)                               AS employee_id,
    TIMESTAMP '2024-01-01 00:00+10'
        + make_interval(days => s.id % 1460,
                        hours => (s.id % 14))    AS starts_at,
    TIMESTAMP '2024-01-01 00:00+10'
        + make_interval(days => s.id % 1460,
                        hours => (s.id % 14) + 2) AS ends_at,
    'завершено'                                   AS status,
    800.00 + 100.00 * (s.id % 20)                 AS total_price
FROM generate_series(1, 100000) AS s(id);

ANALYZE bookings;

SELECT COUNT(*) AS bookings_total FROM bookings;
