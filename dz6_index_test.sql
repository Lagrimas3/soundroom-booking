-- ДЗ 6. Сравнение плана запроса до и после создания индекса
-- База данных: soundroom_big (копия soundroom, 100 000 дополнительных броней)
-- Целевой запрос: сколько броней начинается 2026-11-05 (часовой пояс Владивостока)

-- Запрос, который будем проверять
SELECT COUNT(*)
FROM bookings
WHERE starts_at >= TIMESTAMPTZ '2026-11-05 00:00+10'
  AND starts_at <  TIMESTAMPTZ '2026-11-06 00:00+10';

-- ПЛАН ДО ИНДЕКСА (EXPLAIN ANALYZE, COSTS, TIMING OFF):
-- Aggregate  (actual rows=1 loops=1)
--   ->  Seq Scan on bookings  (actual rows=69 loops=1)
--         Filter: ((starts_at >= '2026-11-05 00:00:00+10'::timestamp with time zone) AND (starts_at < '2026-11-06 00:00:00+10'::timestamp with time zone))
--         Rows Removed by Filter: 99972
--         Buffers: shared hit=1137
-- Planning Time: 0.068 ms
-- Execution Time: 19.175 ms
-- Стоимость: cost=2637.77..2637.78

-- Создаём индекс по колонке, участвующей в условии WHERE
CREATE INDEX bookings_starts_at_idx ON bookings (starts_at);

-- Обновляем статистику, чтобы планировщик увидел новый индекс
ANALYZE bookings;

-- ПЛАН ПОСЛЕ ИНДЕКСА (EXPLAIN ANALYZE, COSTS, TIMING OFF):
-- Aggregate  (actual rows=1 loops=1)
--   ->  Index Only Scan using bookings_starts_at_idx on bookings  (actual rows=69 loops=1)
--         Index Cond: ((starts_at >= '2026-11-05 00:00:00+10'::timestamp with time zone) AND (starts_at < '2026-11-06 00:00:00+10'::timestamp with time zone))
--         Heap Fetches: 1
--         Buffers: shared hit=2 read=2
-- Planning Time: 0.178 ms
-- Execution Time: 0.604 ms
-- Стоимость: cost=9.78..9.79

-- ВЫВОД
-- Запрос читает малую долю строк (69 из 100 041), поэтому после создания индекса
-- PostgreSQL переключается на Index Only Scan: время выполнения упало
-- с 19.175 мс до 0.604 мс, число прочитанных буферов — с 1137 до 4.
-- До индекса планировщик выбирал последовательное сканирование, потому что
-- при большой доле строк индекс дороже чтения таблицы целиком.
