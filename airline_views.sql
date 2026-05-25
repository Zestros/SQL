-- Представления

-- 1. Подробная информация по рейсам
CREATE OR REPLACE VIEW flight_details AS
SELECT
    f.id AS flight_id,
    f.flight_number,
    dep.code AS departure_code,
    dep.city AS departure_city,
    arr.code AS arrival_code,
    arr.city AS arrival_city,
    a.board_number,
    a.model AS aircraft_model,
    e.full_name AS responsible_employee,
    f.departure_time,
    f.arrival_time,
    f.status,
    f.base_price
FROM flights f
JOIN routes r ON f.route_id = r.id
JOIN airports dep ON r.departure_airport_id = dep.id
JOIN airports arr ON r.arrival_airport_id = arr.id
JOIN aircrafts a ON f.aircraft_id = a.id
JOIN employees e ON f.employee_id = e.id;

-- 2. Подробная информация по бронированиям и билетам
CREATE OR REPLACE VIEW booking_details AS
SELECT
    b.id AS booking_id,
    p.full_name AS passenger_name,
    p.passport_number,
    f.flight_number,
    t.ticket_number,
    t.seat_number,
    t.ticket_class,
    t.price,
    b.status AS booking_status,
    pay.status AS payment_status,
    pay.payment_method
FROM bookings b
JOIN passengers p ON b.passenger_id = p.id
JOIN flights f ON b.flight_id = f.id
LEFT JOIN tickets t ON t.booking_id = b.id
LEFT JOIN payments pay ON pay.booking_id = b.id;

-- 3. Статистика продаж по рейсам
CREATE OR REPLACE VIEW flight_sales_stat AS
SELECT
    f.flight_number,
    COUNT(t.id) AS tickets_count,
    SUM(CASE WHEN pay.status = 'success' THEN pay.amount ELSE 0 END) AS total_income
FROM flights f
LEFT JOIN bookings b ON b.flight_id = f.id
LEFT JOIN tickets t ON t.booking_id = b.id
LEFT JOIN payments pay ON pay.booking_id = b.id
GROUP BY f.flight_number;
