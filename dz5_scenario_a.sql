SELECT 'ШАГ 0. Проверка до начала: брони клиента 20 и остатки оборудования 1 и 3' AS step;

SELECT id, client_id, room_id, starts_at, status
FROM bookings
WHERE client_id = 20;

SELECT id, name, available_count
FROM equipment
WHERE id IN (1, 3)
ORDER BY id;

BEGIN;

INSERT INTO bookings (client_id, room_id, employee_id, starts_at, ends_at, status, total_price)
VALUES (20, 2, 1, '2026-12-10 18:00+10', '2026-12-10 21:00+10', 'ожидает оплаты', 1800.00);

INSERT INTO booking_equipment (booking_id, equipment_id, quantity)
VALUES (currval('bookings_id_seq'), 1, 1);

INSERT INTO booking_equipment (booking_id, equipment_id, quantity)
VALUES (currval('bookings_id_seq'), 3, 1);

UPDATE equipment
SET available_count = available_count - 1
WHERE id IN (1, 3);

COMMIT;

SELECT 'ШАГ 3. Проверка после COMMIT: новая бронь клиента 20 и её позиции' AS step;

SELECT id, client_id, room_id, starts_at, status
FROM bookings
WHERE client_id = 20;

SELECT booking_id, equipment_id, quantity
FROM booking_equipment
WHERE booking_id = (SELECT max(id) FROM bookings WHERE client_id = 20);

SELECT id, name, available_count
FROM equipment
WHERE id IN (1, 3)
ORDER BY id;
