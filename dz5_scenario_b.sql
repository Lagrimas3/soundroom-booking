SELECT 'ШАГ 0. Проверка до начала: брони клиента 19 и остаток оборудования 2' AS step;

SELECT id, client_id, room_id, starts_at, status
FROM bookings
WHERE client_id = 19;

SELECT id, name, available_count
FROM equipment
WHERE id = 2;

BEGIN;

INSERT INTO bookings (client_id, room_id, employee_id, starts_at, ends_at, status, total_price)
VALUES (19, 1, 1, '2026-12-11 18:00+10', '2026-12-11 20:00+10', 'ожидает оплаты', 800.00);

SELECT 'ШАГ 1. Первое изменение выполнено, бронь видна внутри транзакции' AS step;

SELECT id, client_id, room_id, starts_at, status
FROM bookings
WHERE client_id = 19;

SELECT 'ШАГ 2. Второй шаг с некорректными данными: оборудование id 999 не существует' AS step;

INSERT INTO booking_equipment (booking_id, equipment_id, quantity)
VALUES (currval('bookings_id_seq'), 999, 1);

ROLLBACK;

SELECT 'ШАГ 3. Проверка после ROLLBACK: состояние совпадает с исходным' AS step;

SELECT id, client_id, room_id, starts_at, status
FROM bookings
WHERE client_id = 19;

SELECT id, name, available_count
FROM equipment
WHERE id = 2;
