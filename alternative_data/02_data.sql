INSERT INTO subscribers (first_name, last_name, phone_number, email, status, balance) VALUES
('Kirill', 'Ivanov', '+79991234567', 'thausoma@mail.com', 'ACTIVE', 500.00),
('Anna', 'Petrova', '+79992345678', 'anna.p@mail.com', 'ACTIVE', 100.00),
('Ivan', 'Smirnov', '+79993456789', 'ivan.sm@mail.com', 'SUSPENDED', -250.00),
('Elena', 'Sidorova', '+79994567890', 'elena.s@mail.com', 'ACTIVE', 1200.00),
('Dmitry', 'Volkov', '+79995678901', 'd.volkov@mail.com', 'BLOCKED', -1500.00),
('Maria', 'Kuznetsova', '+79996789012', NULL, 'ACTIVE', 0.00),
('Alexey', 'Sokolov', '+79997890123', 'sokolov.a@mail.com', 'TERMINATED', 0.00);

INSERT INTO tariff_plans (plan_name, monthly_fee, description, is_active) VALUES
('Базовый спутник', 300.00, 'Основные федеральные каналы', TRUE),
('Кино HD', 600.00, 'Пакет фильмов в высоком качестве', TRUE),
('Спорт Премиум', 800.00, 'Спортивные трансляции со всего мира', TRUE),
('Архивный 2024', 250.00, 'Старый тариф, закрыт для подключения', FALSE);

INSERT INTO equipment (subscriber_id, serial_number, type, status) VALUES
(1, 'STB-10001', 'Receiver', 'INSTALLED'),
(1, 'CAM-20001', 'CAM-Module', 'INSTALLED'),
(2, 'STB-10002', 'Receiver', 'INSTALLED'),
(3, 'STB-10003', 'Receiver', 'BROKEN'),
(4, 'STB-10004', 'Receiver', 'INSTALLED'),
(5, 'CAM-20002', 'CAM-Module', 'INSTALLED'),
(6, 'STB-10005', 'Receiver', 'INSTALLED'),
(7, 'STB-10006', 'Receiver', 'RETURNED');

INSERT INTO subscriptions (equipment_id, plan_id, start_date) VALUES
(1, 2, '2025-01-10'),
(2, 3, '2025-02-15'),
(3, 1, '2025-01-20'),
(4, 1, '2024-11-05'),
(5, 2, '2025-03-01'),
(6, 1, '2024-08-12');

INSERT INTO invoices (subscriber_id, billing_period, total_amount, status) VALUES
(1, '2025-04', 1400.00, 'PAID'),
(2, '2025-04', 300.00, 'PENDING'),
(3, '2025-04', 300.00, 'OVERDUE'),
(4, '2025-04', 600.00, 'PAID'),
(5, '2025-04', 300.00, 'OVERDUE'),
(1, '2025-03', 1400.00, 'PAID');

INSERT INTO payments (invoice_id, amount, status) VALUES
(1, 1400.00, 'SUCCESS'),
(4, 600.00, 'SUCCESS'),
(6, 1400.00, 'SUCCESS'),
(2, 100.00, 'FAILED'),
(5, 50.00, 'REFUNDED');

INSERT INTO support_tickets (subscriber_id, equipment_id, description, status) VALUES
(3, 4, 'Приставка не включается, горит красная лампочка', 'OPEN'),
(5, 6, 'Пропал сигнал на всех каналах', 'IN_PROGRESS'),
(1, 1, 'Рассыпается картинка на HD каналах', 'RESOLVED'),
(2, 3, 'Как оплатить счет картой?', 'RESOLVED');