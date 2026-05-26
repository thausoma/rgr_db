CREATE TABLE subscribers (
    subscriber_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100),
    status VARCHAR(20) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'SUSPENDED', 'TERMINATED', 'BLOCKED')),
    balance NUMERIC(10,2) DEFAULT 0.00,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tariff_plans (
    plan_id SERIAL PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL,
    monthly_fee NUMERIC(10,2) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE equipment (
    equipment_id SERIAL PRIMARY KEY,
    subscriber_id INTEGER REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    serial_number VARCHAR(50) UNIQUE NOT NULL,
    type VARCHAR(30) NOT NULL,
    status VARCHAR(20) DEFAULT 'INSTALLED'
);

CREATE TABLE subscriptions (
    subscription_id SERIAL PRIMARY KEY,
    equipment_id INTEGER REFERENCES equipment(equipment_id) ON DELETE CASCADE,
    plan_id INTEGER REFERENCES tariff_plans(plan_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE
);

CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    subscriber_id INTEGER REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    billing_period VARCHAR(7) NOT NULL CHECK (billing_period ~ '^\d{4}-(0[1-9]|1[0-2])$'),
    total_amount NUMERIC(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PAID', 'OVERDUE', 'CANCELLED'))
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    invoice_id INTEGER NOT NULL REFERENCES invoices(invoice_id) ON DELETE RESTRICT,
    amount NUMERIC(10,2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'SUCCESS' CHECK (status IN ('SUCCESS', 'REFUNDED', 'FAILED'))
);

CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    subscriber_id INTEGER REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    equipment_id INTEGER REFERENCES equipment(equipment_id) ON DELETE SET NULL,
    description TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'OPEN' CHECK (status IN ('OPEN', 'IN_PROGRESS', 'RESOLVED')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_subscribers_status ON subscribers(status);
CREATE INDEX idx_invoices_billing_period ON invoices(billing_period);