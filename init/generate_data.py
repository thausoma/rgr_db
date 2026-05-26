import random
from datetime import datetime, timedelta
from faker import Faker

fake = Faker('ru_RU')

NUM_SUBSCRIBERS = 100
NUM_EQUIPMENT = 150
NUM_INVOICES = 300
NUM_TICKETS = 50

def generate_sql():
    sql_lines = [
        "-- Автоматически сгенерированные данные для БД Спутникового ТВ",
        "-- Сгенерировано: " + datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        "BEGIN;\n"
    ]

    sql_lines.append("\n-- Тарифные планы")
    sql_lines.append("""
INSERT INTO tariff_plans (plan_id, plan_name, monthly_fee, description, is_active) VALUES
(1, 'Базовый спутник', 300.00, 'Основные федеральные каналы', TRUE),
(2, 'Кино HD', 600.00, 'Пакет фильмов в высоком качестве', TRUE),
(3, 'Спорт Премиум', 800.00, 'Спортивные трансляции со всего мира', TRUE),
(4, 'Архивный 2024', 250.00, 'Старый тариф, закрыт для подключения', FALSE),
(5, 'Ультра 4K', 1200.00, 'Максимальное качество для современных ТВ', TRUE);
SELECT setval('tariff_plans_plan_id_seq', 5, true);
    """)

    sql_lines.append("\n-- Абоненты")
    statuses = ['ACTIVE', 'ACTIVE', 'ACTIVE', 'SUSPENDED', 'TERMINATED', 'BLOCKED']
    
    for i in range(1, NUM_SUBSCRIBERS + 1):
        first_name = fake.first_name()
        last_name = fake.last_name()
        phone = fake.unique.numerify(text='+79#########')
        email = fake.unique.email() if random.random() > 0.2 else "NULL"
        status = random.choice(statuses)
        balance = round(random.uniform(-500.0, 1500.0), 2)
        reg_date = fake.date_between(start_date='-3y', end_date='today').strftime('%Y-%m-%d')
        
        email_val = f"'{email}'" if email != "NULL" else "NULL"
        sql_lines.append(
            f"INSERT INTO subscribers (subscriber_id, first_name, last_name, phone_number, email, status, balance, registration_date) "
            f"VALUES ({i}, '{first_name}', '{last_name}', '{phone}', {email_val}, '{status}', {balance}, '{reg_date}');"
        )
    sql_lines.append(f"SELECT setval('subscribers_subscriber_id_seq', {NUM_SUBSCRIBERS}, true);")

    sql_lines.append("\n-- Оборудование")
    eq_types = ['Receiver', 'CAM-Module', 'Smart-Card']
    eq_statuses = ['INSTALLED', 'INSTALLED', 'BROKEN', 'RETURNED']
    
    for i in range(1, NUM_EQUIPMENT + 1):
        sub_id = random.randint(1, NUM_SUBSCRIBERS)
        serial_num = fake.unique.random_number(digits=6)
        prefix = random.choice(['STB', 'CAM', 'SMC'])
        serial = f"{prefix}-{serial_num}"
        
        eq_type = random.choice(eq_types)
        status = random.choice(eq_statuses)
        
        sql_lines.append(
            f"INSERT INTO equipment (equipment_id, subscriber_id, serial_number, type, status) "
            f"VALUES ({i}, {sub_id}, '{serial}', '{eq_type}', '{status}');"
        )
    sql_lines.append(f"SELECT setval('equipment_equipment_id_seq', {NUM_EQUIPMENT}, true);")

    sql_lines.append("\n-- Подписки")
    for i in range(1, NUM_EQUIPMENT + 1):
        plan_id = random.randint(1, 5)
        start_date = fake.date_between(start_date='-2y', end_date='today')
        
        if random.random() > 0.8:
            end_date = start_date + timedelta(days=random.randint(30, 365))
            end_val = f"'{end_date.strftime('%Y-%m-%d')}'"
        else:
            end_val = "NULL"
            
        sql_lines.append(
            f"INSERT INTO subscriptions (subscription_id, equipment_id, plan_id, start_date, end_date) "
            f"VALUES ({i}, {i}, {plan_id}, '{start_date.strftime('%Y-%m-%d')}', {end_val});"
        )
    sql_lines.append(f"SELECT setval('subscriptions_subscription_id_seq', {NUM_EQUIPMENT}, true);")

    sql_lines.append("\n-- Счета")
    inv_statuses = ['PENDING', 'PAID', 'PAID', 'OVERDUE', 'CANCELLED']
    
    for i in range(1, NUM_INVOICES + 1):
        sub_id = random.randint(1, NUM_SUBSCRIBERS)
        year = random.choice([2024, 2025])
        month = random.randint(1, 12)
        billing_period = f"{year}-{month:02d}"
        amount = random.choice([250.00, 300.00, 600.00, 800.00, 1100.00, 1400.00])
        status = random.choice(inv_statuses)
        
        sql_lines.append(
            f"INSERT INTO invoices (invoice_id, subscriber_id, billing_period, total_amount, status) "
            f"VALUES ({i}, {sub_id}, '{billing_period}', {amount}, '{status}');"
        )
    sql_lines.append(f"SELECT setval('invoices_invoice_id_seq', {NUM_INVOICES}, true);")

    sql_lines.append("\n-- Платежи")
    pay_statuses = ['SUCCESS', 'SUCCESS', 'FAILED', 'REFUNDED']
    payment_id = 1
    
    for i in range(1, NUM_INVOICES + 1):
        if random.random() > 0.3:
            amount = random.choice([250.00, 300.00, 600.00, 800.00])
            status = random.choice(pay_statuses)
            pay_date = fake.date_time_between(start_date='-1y', end_date='now').strftime('%Y-%m-%d %H:%M:%S')
            
            sql_lines.append(
                f"INSERT INTO payments (payment_id, invoice_id, amount, payment_date, status) "
                f"VALUES ({payment_id}, {i}, {amount}, '{pay_date}', '{status}');"
            )
            payment_id += 1
    sql_lines.append(f"SELECT setval('payments_payment_id_seq', {payment_id - 1}, true);")

    sql_lines.append("\n-- Заявки в техподдержку")
    ticket_statuses = ['OPEN', 'IN_PROGRESS', 'RESOLVED', 'RESOLVED']
    issues = [
        'Нет сигнала со спутника', 'Рассыпается картинка', 
        'Ошибка смарт-карты 14', 'Приставка не включается', 
        'Как сменить тариф?', 'Не прошла оплата'
    ]
    
    for i in range(1, NUM_TICKETS + 1):
        sub_id = random.randint(1, NUM_SUBSCRIBERS)
        eq_val = random.randint(1, NUM_EQUIPMENT) if random.random() > 0.3 else "NULL"
        desc = random.choice(issues)
        status = random.choice(ticket_statuses)
        created = fake.date_time_between(start_date='-6m', end_date='now').strftime('%Y-%m-%d %H:%M:%S')
        
        sql_lines.append(
            f"INSERT INTO support_tickets (ticket_id, subscriber_id, equipment_id, description, status, created_at) "
            f"VALUES ({i}, {sub_id}, {eq_val}, '{desc}', '{status}', '{created}');"
        )
    sql_lines.append(f"SELECT setval('support_tickets_ticket_id_seq', {NUM_TICKETS}, true);")

    sql_lines.append("\nCOMMIT;\n")

    with open('02_data.sql', 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_lines))
    
    print("Файл 02_data.sql успешно сгенерирован с уникальными данными!")

if __name__ == "__main__":
    generate_sql()