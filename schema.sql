-- SoundRoom: схема базы данных (ДЗ 2)
-- Порядок команд: сначала создаются таблицы, на которые ссылаются внешние ключи.

BEGIN;

-- Справочник сотрудников: кто оформляет брони.
CREATE TABLE employees (
    id          SERIAL PRIMARY KEY,
    full_name   VARCHAR(120) NOT NULL,
    phone       VARCHAR(20)  NOT NULL UNIQUE,
    position    VARCHAR(50)  NOT NULL CHECK (position IN ('admin', 'manager')),
    hired_at    DATE         NOT NULL CHECK (hired_at <= CURRENT_DATE)
);

-- Клиенты студии.
CREATE TABLE clients (
    id            SERIAL PRIMARY KEY,
    full_name     VARCHAR(120) NOT NULL,
    phone         VARCHAR(20)  NOT NULL UNIQUE,
    email         VARCHAR(120) CHECK (email IS NULL OR email LIKE '%_@_%._%'),
    registered_at DATE         NOT NULL DEFAULT CURRENT_DATE
);

-- Фонд репетиционных комнат (справочник, заполнен полным перечнем студии).
CREATE TABLE rooms (
    id           SERIAL PRIMARY KEY,
    name         VARCHAR(50)    NOT NULL UNIQUE,
    capacity     SMALLINT       NOT NULL CHECK (capacity BETWEEN 1 AND 30),
    hourly_price NUMERIC(8,2)   NOT NULL CHECK (hourly_price >= 0),
    has_drums    BOOLEAN        NOT NULL DEFAULT FALSE,
    is_active    BOOLEAN        NOT NULL DEFAULT TRUE
);

-- Арендуемое оборудование и его остаток.
CREATE TABLE equipment (
    id              SERIAL PRIMARY KEY,
    name            VARCHAR(80)  NOT NULL,
    category        VARCHAR(40)  NOT NULL CHECK (category IN ('микрофон', 'комбик', 'пульт', 'стойка')),
    total_count     SMALLINT     NOT NULL CHECK (total_count >= 0),
    available_count SMALLINT     NOT NULL CHECK (available_count BETWEEN 0 AND total_count),
    daily_price     NUMERIC(8,2) NOT NULL CHECK (daily_price >= 0)
);

-- Брони: комната на интервал времени.
CREATE TABLE bookings (
    id          SERIAL PRIMARY KEY,
    client_id   INTEGER        NOT NULL REFERENCES clients(id),
    room_id     INTEGER        NOT NULL REFERENCES rooms(id),
    employee_id INTEGER        NOT NULL REFERENCES employees(id),
    starts_at   TIMESTAMPTZ    NOT NULL,
    ends_at     TIMESTAMPTZ    NOT NULL CHECK (ends_at > starts_at),
    status      VARCHAR(20)    NOT NULL CHECK (status IN ('ожидает оплаты', 'оплачено', 'завершено', 'отменено')),
    total_price NUMERIC(10,2)  NOT NULL CHECK (total_price >= 0),
    paid_at     TIMESTAMPTZ,          -- NULL, пока бронь не оплачена
    closed_at   TIMESTAMPTZ           -- NULL, пока бронь не завершена
);

-- Связующая таблица M:N: оборудование внутри брони.
CREATE TABLE booking_equipment (
    id           SERIAL PRIMARY KEY,
    booking_id   INTEGER   NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
    equipment_id INTEGER   NOT NULL REFERENCES equipment(id),
    quantity     SMALLINT  NOT NULL CHECK (quantity >= 1),
    UNIQUE (booking_id, equipment_id)   -- одно оборудование не дублируется внутри брони
);

COMMIT;
