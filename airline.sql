-- Авиакомпания

-- 1. Аэропорты

CREATE TABLE airports (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    city VARCHAR(80) NOT NULL,
    country VARCHAR(80) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO airports (code, name, city, country) VALUES
('SVO', 'Шереметьево', 'Москва', 'Россия'),
('LED', 'Пулково', 'Санкт-Петербург', 'Россия'),
('KZN', 'Казань', 'Казань', 'Россия'),
('AER', 'Сочи', 'Сочи', 'Россия'),
('OVB', 'Толмачево', 'Новосибирск', 'Россия'),
('SVX', 'Кольцово', 'Екатеринбург', 'Россия');


-- 2. Самолеты

CREATE TABLE aircrafts (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    board_number VARCHAR(20) NOT NULL UNIQUE,
    model VARCHAR(80) NOT NULL,
    seats_count INT UNSIGNED NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    PRIMARY KEY (id)
);

INSERT INTO aircrafts (board_number, model, seats_count, status) VALUES
('RA-73001', 'Airbus A320', 180, 'active'),
('RA-73002', 'Boeing 737-800', 189, 'active'),
('RA-73003', 'Sukhoi Superjet 100', 100, 'active'),
('RA-73004', 'Airbus A321', 220, 'repair'),
('RA-73005', 'Boeing 777-300', 350, 'active');


-- 3. Маршруты

CREATE TABLE routes (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    departure_airport_id INT UNSIGNED NOT NULL,
    arrival_airport_id INT UNSIGNED NOT NULL,
    distance_km INT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_routes_departure_airport
        FOREIGN KEY (departure_airport_id) REFERENCES airports(id),
    CONSTRAINT fk_routes_arrival_airport
        FOREIGN KEY (arrival_airport_id) REFERENCES airports(id)
);

INSERT INTO routes (departure_airport_id, arrival_airport_id, distance_km) VALUES
(1, 2, 635),
(1, 3, 720),
(1, 4, 1360),
(2, 4, 1935),
(3, 5, 1740),
(6, 1, 1420),
(5, 4, 3310);


-- 4. Сотрудники

CREATE TABLE employees (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(120) NOT NULL,
    position VARCHAR(80) NOT NULL,
    phone VARCHAR(30),
    hire_date DATE NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO employees (full_name, position, phone, hire_date) VALUES
('Иванов Алексей Петрович', 'Пилот', '+79990000001', '2020-03-15'),
('Петрова Анна Игоревна', 'Бортпроводник', '+79990000002', '2021-06-01'),
('Сидоров Максим Олегович', 'Диспетчер', '+79990000003', '2019-11-20'),
('Козлова Мария Сергеевна', 'Кассир', '+79990000004', '2022-02-10'),
('Николаев Павел Андреевич', 'Пилот', '+79990000005', '2018-08-05');


-- 5. Рейсы

CREATE TABLE flights (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    flight_number VARCHAR(20) NOT NULL,
    route_id INT UNSIGNED NOT NULL,
    aircraft_id INT UNSIGNED NOT NULL,
    employee_id INT UNSIGNED NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'planned',
    base_price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_flights_route
        FOREIGN KEY (route_id) REFERENCES routes(id),
    CONSTRAINT fk_flights_aircraft
        FOREIGN KEY (aircraft_id) REFERENCES aircrafts(id),
    CONSTRAINT fk_flights_employee
        FOREIGN KEY (employee_id) REFERENCES employees(id)
);

INSERT INTO flights (flight_number, route_id, aircraft_id, employee_id, departure_time, arrival_time, status, base_price) VALUES
('SU-101', 1, 1, 1, '2026-06-01 09:00:00', '2026-06-01 10:40:00', 'planned', 5500.00),
('SU-202', 2, 2, 5, '2026-06-01 12:00:00', '2026-06-01 13:45:00', 'planned', 6200.00),
('SU-303', 3, 5, 1, '2026-06-02 07:30:00', '2026-06-02 10:00:00', 'planned', 9500.00),
('SU-404', 4, 2, 5, '2026-06-03 15:00:00', '2026-06-03 18:10:00', 'delayed', 11500.00),
('SU-505', 5, 3, 1, '2026-06-04 11:20:00', '2026-06-04 14:30:00', 'planned', 10200.00),
('SU-606', 6, 1, 5, '2026-06-05 08:10:00', '2026-06-05 10:20:00', 'cancelled', 8700.00);


-- 6. Пассажиры

CREATE TABLE passengers (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(120) NOT NULL,
    passport_number VARCHAR(30) NOT NULL UNIQUE,
    phone VARCHAR(30),
    email VARCHAR(120),
    PRIMARY KEY (id)
);

INSERT INTO passengers (full_name, passport_number, phone, email) VALUES
('Смирнов Дмитрий Алексеевич', '4510 123456', '+79001112233', 'smirnov@example.com'),
('Васильева Ольга Петровна', '4012 654321', '+79004445566', 'vasileva@example.com'),
('Морозов Илья Сергеевич', '5015 777888', '+79007778899', 'morozov@example.com'),
('Федорова Елена Игоревна', '3311 222333', '+79000001122', 'fedorova@example.com'),
('Кузнецов Артем Павлович', '2909 555666', '+79003334455', 'kuznetsov@example.com');


-- 7. Бронирования

CREATE TABLE bookings (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    passenger_id INT UNSIGNED NOT NULL,
    flight_id INT UNSIGNED NOT NULL,
    booking_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'created',
    PRIMARY KEY (id),
    CONSTRAINT fk_bookings_passenger
        FOREIGN KEY (passenger_id) REFERENCES passengers(id),
    CONSTRAINT fk_bookings_flight
        FOREIGN KEY (flight_id) REFERENCES flights(id)
);

INSERT INTO bookings (passenger_id, flight_id, booking_date, status) VALUES
(1, 1, '2026-05-20 12:10:00', 'paid'),
(2, 1, '2026-05-20 12:15:00', 'paid'),
(3, 2, '2026-05-21 09:30:00', 'created'),
(4, 3, '2026-05-22 16:45:00', 'paid'),
(5, 4, '2026-05-23 18:00:00', 'cancelled'),
(1, 5, '2026-05-24 10:20:00', 'paid');


-- 8. Билеты

CREATE TABLE tickets (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    booking_id INT UNSIGNED NOT NULL,
    ticket_number VARCHAR(30) NOT NULL UNIQUE,
    seat_number VARCHAR(10),
    ticket_class VARCHAR(30) NOT NULL DEFAULT 'economy',
    price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_tickets_booking
        FOREIGN KEY (booking_id) REFERENCES bookings(id)
);

INSERT INTO tickets (booking_id, ticket_number, seat_number, ticket_class, price) VALUES
(1, 'TCK-000001', '12A', 'economy', 5500.00),
(2, 'TCK-000002', '12B', 'economy', 5500.00),
(3, 'TCK-000003', NULL, 'economy', 6200.00),
(4, 'TCK-000004', '03A', 'business', 18000.00),
(5, 'TCK-000005', NULL, 'economy', 11500.00),
(6, 'TCK-000006', '08C', 'economy', 10200.00);


-- 9. Оплаты

CREATE TABLE payments (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    booking_id INT UNSIGNED NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATETIME,
    payment_method VARCHAR(40) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'new',
    PRIMARY KEY (id),
    CONSTRAINT fk_payments_booking
        FOREIGN KEY (booking_id) REFERENCES bookings(id)
);

INSERT INTO payments (booking_id, amount, payment_date, payment_method, status) VALUES
(1, 5500.00, '2026-05-20 12:20:00', 'card', 'success'),
(2, 5500.00, '2026-05-20 12:25:00', 'card', 'success'),
(3, 6200.00, NULL, 'card', 'new'),
(4, 18000.00, '2026-05-22 16:50:00', 'cash', 'success'),
(5, 11500.00, NULL, 'card', 'cancelled'),
(6, 10200.00, '2026-05-24 10:30:00', 'card', 'success');
