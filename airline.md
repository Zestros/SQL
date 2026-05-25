# Описание структуры БД «Авиакомпания»

База данных предназначена для автоматизации работы небольшой авиакомпании. Она хранит информацию об аэропортах, самолётах, маршрутах, рейсах, сотрудниках, пассажирах, бронированиях, билетах и оплатах.

## Таблицы базы данных

### 1. `airports` — аэропорты

Хранит список аэропортов, которые используются в маршрутах.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор аэропорта |
| `code` | `VARCHAR(10)` | Код аэропорта, например `SVO`, `LED`; уникальное поле |
| `name` | `VARCHAR(150)` | Название аэропорта |
| `city` | `VARCHAR(80)` | Город |
| `country` | `VARCHAR(80)` | Страна |

**Ключи:**

- `PRIMARY KEY (id)`
- `UNIQUE (code)`

---

### 2. `aircrafts` — самолёты

Хранит данные о самолётах авиакомпании.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор самолёта |
| `board_number` | `VARCHAR(20)` | Бортовой номер самолёта; уникальное поле |
| `model` | `VARCHAR(80)` | Модель самолёта |
| `seats_count` | `INT UNSIGNED` | Количество мест в самолёте |
| `status` | `VARCHAR(30)` | Статус самолёта: `active`, `repair`, `inactive` |

**Ключи:**

- `PRIMARY KEY (id)`
- `UNIQUE (board_number)`

---

### 3. `routes` — маршруты

Хранит направления перелётов между аэропортами.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор маршрута |
| `departure_airport_id` | `INT UNSIGNED` | Аэропорт отправления |
| `arrival_airport_id` | `INT UNSIGNED` | Аэропорт прибытия |
| `distance_km` | `INT UNSIGNED` | Расстояние между аэропортами в километрах |

**Ключи:**

- `PRIMARY KEY (id)`
- `FOREIGN KEY (departure_airport_id) REFERENCES airports(id)`
- `FOREIGN KEY (arrival_airport_id) REFERENCES airports(id)`

---

### 4. `employees` — сотрудники

Хранит сотрудников авиакомпании.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор сотрудника |
| `full_name` | `VARCHAR(120)` | ФИО сотрудника |
| `position` | `VARCHAR(80)` | Должность сотрудника |
| `phone` | `VARCHAR(30)` | Телефон сотрудника |
| `hire_date` | `DATE` | Дата приёма на работу |

**Ключи:**

- `PRIMARY KEY (id)`

---

### 5. `flights` — рейсы

Хранит конкретные рейсы авиакомпании.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор рейса |
| `flight_number` | `VARCHAR(20)` | Номер рейса, например `SU-101` |
| `route_id` | `INT UNSIGNED` | Маршрут рейса |
| `aircraft_id` | `INT UNSIGNED` | Самолёт, назначенный на рейс |
| `employee_id` | `INT UNSIGNED` | Ответственный сотрудник |
| `departure_time` | `DATETIME` | Дата и время вылета |
| `arrival_time` | `DATETIME` | Дата и время прилёта |
| `status` | `VARCHAR(30)` | Статус рейса: `planned`, `delayed`, `cancelled`, `completed` |
| `base_price` | `DECIMAL(10,2)` | Базовая цена билета |

**Ключи:**

- `PRIMARY KEY (id)`
- `FOREIGN KEY (route_id) REFERENCES routes(id)`
- `FOREIGN KEY (aircraft_id) REFERENCES aircrafts(id)`
- `FOREIGN KEY (employee_id) REFERENCES employees(id)`

---

### 6. `passengers` — пассажиры

Хранит пассажиров и их контактные данные.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор пассажира |
| `full_name` | `VARCHAR(120)` | ФИО пассажира |
| `passport_number` | `VARCHAR(30)` | Номер паспорта; уникальное поле |
| `phone` | `VARCHAR(30)` | Телефон пассажира |
| `email` | `VARCHAR(120)` | Электронная почта пассажира |

**Ключи:**

- `PRIMARY KEY (id)`
- `UNIQUE (passport_number)`

---

### 7. `bookings` — бронирования

Хранит бронирования пассажиров на рейсы.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор бронирования |
| `passenger_id` | `INT UNSIGNED` | Пассажир, который сделал бронирование |
| `flight_id` | `INT UNSIGNED` | Рейс, на который сделано бронирование |
| `booking_date` | `DATETIME` | Дата и время бронирования |
| `status` | `VARCHAR(30)` | Статус бронирования: `created`, `paid`, `cancelled` |

**Ключи:**

- `PRIMARY KEY (id)`
- `FOREIGN KEY (passenger_id) REFERENCES passengers(id)`
- `FOREIGN KEY (flight_id) REFERENCES flights(id)`

---

### 8. `tickets` — билеты

Хранит билеты, оформленные по бронированиям.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор билета |
| `booking_id` | `INT UNSIGNED` | Бронирование, по которому создан билет |
| `ticket_number` | `VARCHAR(30)` | Номер билета; уникальное поле |
| `seat_number` | `VARCHAR(10)` | Номер места, например `12A` |
| `ticket_class` | `VARCHAR(30)` | Класс билета: `economy`, `business`, `first` |
| `price` | `DECIMAL(10,2)` | Цена билета |

**Ключи:**

- `PRIMARY KEY (id)`
- `UNIQUE (ticket_number)`
- `FOREIGN KEY (booking_id) REFERENCES bookings(id)`

---

### 9. `payments` — оплаты

Хранит информацию об оплатах бронирований.

| Поле | Тип | Описание |
|---|---|---|
| `id` | `INT UNSIGNED AUTO_INCREMENT` | Первичный ключ, уникальный идентификатор оплаты |
| `booking_id` | `INT UNSIGNED` | Бронирование, которое оплачивается |
| `amount` | `DECIMAL(10,2)` | Сумма оплаты |
| `payment_date` | `DATETIME` | Дата и время оплаты |
| `payment_method` | `VARCHAR(40)` | Способ оплаты: `card`, `cash`, `online` |
| `status` | `VARCHAR(30)` | Статус оплаты: `new`, `success`, `cancelled`, `error` |

**Ключи:**

- `PRIMARY KEY (id)`
- `FOREIGN KEY (booking_id) REFERENCES bookings(id)`

---

## Связи между таблицами

| Связь | Тип связи | Описание |
|---|---|---|
| `airports.id` → `routes.departure_airport_id` | 1 ко многим | Один аэропорт может быть аэропортом отправления во многих маршрутах |
| `airports.id` → `routes.arrival_airport_id` | 1 ко многим | Один аэропорт может быть аэропортом прибытия во многих маршрутах |
| `routes.id` → `flights.route_id` | 1 ко многим | Один маршрут может использоваться в нескольких рейсах |
| `aircrafts.id` → `flights.aircraft_id` | 1 ко многим | Один самолёт может выполнять несколько рейсов |
| `employees.id` → `flights.employee_id` | 1 ко многим | Один сотрудник может быть ответственным за несколько рейсов |
| `passengers.id` → `bookings.passenger_id` | 1 ко многим | Один пассажир может сделать несколько бронирований |
| `flights.id` → `bookings.flight_id` | 1 ко многим | На один рейс может быть несколько бронирований |
| `bookings.id` → `tickets.booking_id` | 1 ко многим | По одному бронированию может быть создан один или несколько билетов |
| `bookings.id` → `payments.booking_id` | 1 ко многим | По одному бронированию может быть одна или несколько оплат |

# Простые SQL-запросы
## 1. Просмотр всех аэропортов

```sql
SELECT * FROM airports;
```

Запрос выводит список всех аэропортов из таблицы `airports`.

---

## 2. Просмотр всех самолётов

```sql
SELECT * FROM aircrafts;
```

Запрос показывает все самолёты авиакомпании: бортовой номер, модель, количество мест и статус.

---

## 3. Просмотр всех пассажиров

```sql
SELECT * FROM passengers;
```

Запрос выводит список пассажиров с паспортными и контактными данными.

---

## 4. Просмотр всех рейсов

```sql
SELECT * FROM flights;
```

Запрос выводит все рейсы из таблицы `flights`.

---

## 5. Просмотр подробной информации о рейсах

```sql
SELECT * FROM flight_details;
```

Запрос использует представление `flight_details` и показывает рейсы в удобном виде: номер рейса, города вылета и прибытия, самолёт, время и статус.

---

## 6. Поиск рейсов по статусу

```sql
SELECT *
FROM flights
WHERE status = 'planned';
```

Запрос выводит только запланированные рейсы.

Возможные статусы:

```text
planned
completed
delayed
cancelled
```

---

## 7. Поиск пассажира по паспорту

```sql
SELECT *
FROM passengers
WHERE passport_number = '4510123456';
```

Запрос ищет пассажира по номеру паспорта.

---

## 8. Добавление нового аэропорта

```sql
INSERT INTO airports (code, name, city, country)
VALUES ('AER', 'Сочи', 'Сочи', 'Россия');
```

Запрос добавляет новый аэропорт в справочник аэропортов.

---

## 9. Добавление нового самолёта

```sql
INSERT INTO aircrafts (board_number, model, seats_count, status)
VALUES ('RA-73010', 'Airbus A320', 180, 'active');
```

Запрос добавляет новый самолёт.

---

## 10. Добавление нового пассажира

```sql
INSERT INTO passengers (full_name, passport_number, phone, email)
VALUES ('Кузнецов Артём Сергеевич', '4510999888', '+79009998877', 'kuznetsov@example.com');
```

Запрос добавляет нового пассажира.

---

## 11. Добавление нового маршрута

```sql
INSERT INTO routes (departure_airport_id, arrival_airport_id, distance_km)
VALUES (1, 3, 720);
```

Запрос добавляет маршрут между двумя аэропортами.

`departure_airport_id` — аэропорт отправления.  
`arrival_airport_id` — аэропорт прибытия.

---

## 12. Добавление нового рейса

```sql
INSERT INTO flights (
    flight_number,
    route_id,
    aircraft_id,
    employee_id,
    departure_time,
    arrival_time,
    status,
    base_price
)
VALUES (
    'SU-777',
    1,
    1,
    1,
    '2026-06-10 10:00:00',
    '2026-06-10 12:00:00',
    'planned',
    6500.00
);
```

Запрос создаёт новый рейс.

---

## 13. Создание бронирования

```sql
INSERT INTO bookings (passenger_id, flight_id, status)
VALUES (1, 1, 'created');
```

Запрос создаёт бронирование для пассажира на конкретный рейс.

`passenger_id` — номер пассажира.  
`flight_id` — номер рейса.

---

## 14. Создание билета

```sql
INSERT INTO tickets (booking_id, ticket_number, seat_number, ticket_class, price)
VALUES (1, 'TCK-000010', '12A', 'economy', 6500.00);
```

Запрос создаёт билет по бронированию.

---

## 15. Создание оплаты

```sql
INSERT INTO payments (booking_id, amount, payment_date, payment_method, status)
VALUES (1, 6500.00, NOW(), 'card', 'success');
```

Запрос добавляет оплату по бронированию.

---

## 16. Изменение статуса бронирования после оплаты

```sql
UPDATE bookings
SET status = 'paid'
WHERE id = 1;
```

Запрос меняет статус бронирования на `paid`.

---

## 17. Изменение статуса рейса

```sql
UPDATE flights
SET status = 'delayed'
WHERE id = 1;
```

Запрос меняет статус рейса на `delayed`.

---

## 18. Изменение цены билета

```sql
UPDATE tickets
SET price = 7000.00
WHERE id = 1;
```

Запрос изменяет цену билета.

---

## 19. Отмена бронирования

```sql
UPDATE bookings
SET status = 'cancelled'
WHERE id = 1;
```

Запрос отменяет бронирование без удаления записи из базы.

---

## 20. Удаление пассажира

```sql
DELETE FROM passengers
WHERE id = 5;
```

Запрос удаляет пассажира.

## Представления


### `flight_details`

Показывает подробную информацию о рейсах

### `booking_details`

Показывает информацию о бронированиях

### `flight_sales_stat`

Показывает статистику продаж по рейсам

