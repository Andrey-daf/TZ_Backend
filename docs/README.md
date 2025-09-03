# Database Schema for Online Store

## Сущности БД

### 1. Категории (categories)
- Поддержка неограниченной вложенности через parent_id
- Рекурсивная связь: категория → подкатегория → подподкатегория

### 2. Номенклатура (products)
- Наименование, количество, цена
- Связь с категориями

### 3. Клиенты (customers)
- Наименование, адрес

### 4. Заказы (orders + order_items)
- Возможность заказа разных наборов товаров
- Связь многие-ко-многим через order_items

## Установка

1. Создать БД: `psql -U postgres -f sql/01_create_database.sql`
2. Создать таблицы: `psql -U postgres -d store_db -f sql/02_create_tables.sql`
3. Наполнить данными: `psql -U postgres -d store_db -f sql/03_insert_data.sql`
4. Проверить: `psql -U postgres -d store_db -f sql/04_test_queries.sql`