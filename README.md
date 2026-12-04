2. **UNIQUE:** `INSERT INTO clients (full_name, phone, email) VALUES ('Тест Дубль', '+7 950 100-00-01', NULL)` → ошибка: `duplicate key value violates unique constraint "clients_phone_key"` — телефон `+7 950 100-00-01` уже есть у первого клиента.

Проверки выполнены на PostgreSQL 18.6 (Windows), оба файла отработали на пустой базе целиком без ошибок.
