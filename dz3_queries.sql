-- ДЗ 3. Три запроса SELECT для сотрудника сервиса SoundRoom.
-- База: soundroom, созданная и заполненная скриптами schema.sql и seed.sql из ДЗ 2.

-- ЗАПРОС 01. Список из связанных таблиц.
-- Что показывает: ближайшие брони с именами клиента и комнаты — то, что видит
-- сотрудник в журнале бронирований.
-- Входные значения: нет, постоянные LIMIT 10.
-- Ожидаемый результат: 10 строк, сортировка по дате начала, при совпадении — по id.
-- Этот результат возьму для страницы в ДЗ 7 (список броней).

SELECT b.id AS booking_id,
       c.full_name AS client,
       r.name AS room,
       b.starts_at,
       b.status
FROM bookings b
JOIN clients c ON c.id = b.client_id
JOIN rooms r ON r.id = b.room_id
ORDER BY b.starts_at, b.id
LIMIT 10;

-- ЗАПРОС 02. Поиск по тексту с фильтром.
-- Что показывает: подбор свободного оборудования по фрагменту названия.
-- Входные значения: фрагмент текста и категория (два набора ниже).
-- Ожидаемый результат: только строки, где название содержит фрагмент
-- и выполняется условие по категории и остатку.

-- Набор 1: фрагмент "микрофон", только микрофоны с доступным остатком.
SELECT id, name, category, available_count, daily_price
FROM equipment
WHERE name ILIKE '%микрофон%'
  AND category = 'микрофон'
  AND available_count > 0
ORDER BY name, id;

-- Набор 2: фрагмент "комбик", любой остаток (условие доступности снято).
SELECT id, name, category, available_count, daily_price
FROM equipment
WHERE name ILIKE '%комбик%'
  AND category = 'комбик'
ORDER BY name, id;

-- ЗАПРОС 03. Карточка брони: вычисляемый столбец, CASE, IS NULL, COALESCE.
-- Что показывает: карточку брони с понятным статусом, длительностью
-- и контактами клиента; неоплаченные брони выделяются отдельным статусом.
-- Входные значения: идентификатор брони (ниже — две проверки: оплаченная
-- и неоплаченная, у которой paid_at равен NULL).
-- Ожидаемый результат: статус из CASE, длительность в днях — до closed_at,
-- если бронь закрыта, иначе до контрольной даты '2026-12-07'; для NULL email
-- подставляется 'не указан'.

SELECT b.id AS booking_id,
       c.full_name AS client,
       COALESCE(c.email, 'не указан') AS email,
       r.name AS room,
       b.starts_at,
       b.ends_at,
       CASE
           WHEN b.paid_at IS NULL THEN 'Ожидает оплаты'
           WHEN b.closed_at IS NOT NULL THEN 'Завершена'
           ELSE 'Оплачена, идёт репетиция'
       END AS status_label,
       CASE
           WHEN b.closed_at IS NOT NULL
               THEN b.closed_at::date - b.starts_at::date
           ELSE DATE '2026-12-07' - b.starts_at::date
       END AS duration_days
FROM bookings b
JOIN clients c ON c.id = b.client_id
JOIN rooms r ON r.id = b.room_id
WHERE b.id = 21;

-- Проверка случая NULL: бронь id 25 не оплачена, paid_at равен NULL.
SELECT b.id AS booking_id,
       c.full_name AS client,
       COALESCE(c.email, 'не указан') AS email,
       r.name AS room,
       b.starts_at,
       b.ends_at,
       CASE
           WHEN b.paid_at IS NULL THEN 'Ожидает оплаты'
           WHEN b.closed_at IS NOT NULL THEN 'Завершена'
           ELSE 'Оплачена, идёт репетиция'
       END AS status_label,
       CASE
           WHEN b.closed_at IS NOT NULL
               THEN b.closed_at::date - b.starts_at::date
           ELSE DATE '2026-12-07' - b.starts_at::date
       END AS duration_days
FROM bookings b
JOIN clients c ON c.id = b.client_id
JOIN rooms r ON r.id = b.room_id
WHERE b.id = 25;
