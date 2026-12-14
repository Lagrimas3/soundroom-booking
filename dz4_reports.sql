-- ДЗ 4. Три SQL-отчёта для сотрудника сервиса SoundRoom.
-- База: soundroom, созданная и заполненная скриптами schema.sql и seed.sql из ДЗ 2.

-- ОТЧЁТ 01. Итоги за период.
-- Вопрос сотрудника: сколько броней оформил каждый сотрудник в ноябре 2026
-- и на какую сумму? Важны только сотрудники с тремя и более бронями.
-- Период: начало включительно, конец исключительно:
--   starts_at >= '2026-11-01' и starts_at < '2026-12-01'.
-- Ожидаемый результат: группы по месяцам (DATE_TRUNC) и сотрудникам,
-- итоги COUNT и SUM, отбор групп через HAVING COUNT(*) >= 3.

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

-- Проверка границ периода.
-- Бронь 35 начинается ровно 1 ноября 00:00 — должна войти в отчёт.
-- Бронь 36 начинается ровно 1 декабря 00:00 — должна быть исключена.

SELECT id, starts_at
FROM bookings
WHERE id IN (35, 36)
  AND starts_at >= TIMESTAMPTZ '2026-11-01 00:00+10'
  AND starts_at <  TIMESTAMPTZ '2026-12-01 00:00+10';

-- ОТЧЁТ 02. Сроки и просрочки на контрольную дату.
-- Вопрос сотрудника: какие брони на 2026-12-07 просрочены сильнее среднего?
-- Учитываются брони, у которых плановый конец (ends_at) уже прошёл
-- к контрольной дате, а фактического закрытия не было либо оно произошло
-- позже контрольной даты. Просрочка в днях считается от ends_at
-- до контрольной даты. Среднее по той же выборке — подзапрос.
-- Ожидаемый результат: брони с просрочкой выше средней.
-- Этот отчёт возьму для страницы в ДЗ 7.

SELECT b.id AS booking_id,
       c.full_name AS client,
       b.ends_at::date AS due_date,
       DATE '2026-12-07' - b.ends_at::date AS overdue_days
FROM bookings b
JOIN clients c ON c.id = b.client_id
WHERE b.status <> 'отменено'
  AND b.ends_at::date < DATE '2026-12-07'
  AND (b.closed_at IS NULL OR b.closed_at::date > DATE '2026-12-07')
  AND DATE '2026-12-07' - b.ends_at::date >
      (SELECT AVG(DATE '2026-12-07' - b2.ends_at::date)
       FROM bookings b2
       WHERE b2.status <> 'отменено'
         AND b2.ends_at::date < DATE '2026-12-07'
         AND (b2.closed_at IS NULL OR b2.closed_at::date > DATE '2026-12-07'))
ORDER BY overdue_days DESC, booking_id;

-- Ручная проверка одной записи: бронь 32 заканчивалась 2026-12-03,
-- к контрольной дате 2026-12-07 ещё не была закрыта (закрыта 2026-12-09,
-- то есть позже контрольной даты), просрочка = 7 - 3 = 4 дня,
-- средняя по выборке 25/7 ≈ 3.6 дня, 4 > 3.6 — верно.

-- ОТЧЁТ 03. Лента событий.
-- Вопрос сотрудника: общая хронология — когда начинались и когда
-- закрывались брони? События двух типов объединены через UNION ALL,
-- столбцы в обеих частях одинаковые: время, тип события, номер брони.
-- Ожидаемый результат: в ленте видны события обоих типов.

SELECT b.starts_at AS event_time,
       'Начало брони' AS event_type,
       b.id AS booking_id
FROM bookings b
UNION ALL
SELECT b.closed_at,
       'Закрытие брони',
       b.id
FROM bookings b
WHERE b.closed_at IS NOT NULL
ORDER BY event_time, booking_id
LIMIT 15;
