-- 1. (SELECT) Простая выборка: список всех абонентов
SELECT first_name, last_name, phone_number, email 
FROM subscribers;

-- 2. (SELECT) Простая выборка: список доступных тарифных планов
SELECT plan_name, monthly_fee, description 
FROM tariff_plans;

-- 3. (SELECT) Простая выборка: перечень всего оборудования в системе
SELECT serial_number, type, status 
FROM equipment;

-- 4. (WHERE) Фильтрация: поиск абонентов с отрицательным балансом (должников)
SELECT first_name, last_name, phone_number, balance 
FROM subscribers 
WHERE balance < 0;

-- 5. (WHERE) Фильтрация: список неоплаченных и просроченных счетов
SELECT invoice_id, subscriber_id, billing_period, total_amount 
FROM invoices 
WHERE status IN ('PENDING', 'OVERDUE');

-- 6. (JOIN) Объединение: детальная информация об оборудовании каждого абонента
SELECT s.first_name, s.last_name, e.serial_number, e.type, e.status
FROM subscribers s
JOIN equipment e ON s.subscriber_id = e.subscriber_id;

-- 7. (JOIN) Объединение: история обращений в поддержку с указанием имени клиента и тарифа
SELECT t.ticket_id, s.first_name, s.last_name, t.description, t.status, t.created_at
FROM support_tickets t
JOIN subscribers s ON t.subscriber_id = s.subscriber_id;

-- 8. (GROUP BY + COUNT) Агрегация: количество обращений в поддержку по их статусам
SELECT status, COUNT(*) AS tickets_count
FROM support_tickets
GROUP BY status;

-- 9. (GROUP BY + SUM + HAVING) Агрегация и фильтрация групп: абоненты, которым выставлено счетов на сумму более 1000
SELECT subscriber_id, SUM(total_amount) AS total_invoiced
FROM invoices
GROUP BY subscriber_id
HAVING SUM(total_amount) > 1000;

-- 10. (WITH + ORDER BY + LIMIT) Сложный запрос: Топ-3 абонента по сумме успешных платежей
WITH SuccessfulPayments AS (
    SELECT i.subscriber_id, SUM(p.amount) AS total_paid
    FROM payments p
    JOIN invoices i ON p.invoice_id = i.invoice_id
    WHERE p.status = 'SUCCESS'
    GROUP BY i.subscriber_id
)
SELECT s.first_name, s.last_name, sp.total_paid
FROM subscribers s
JOIN SuccessfulPayments sp ON s.subscriber_id = sp.subscriber_id
ORDER BY sp.total_paid DESC
LIMIT 3;