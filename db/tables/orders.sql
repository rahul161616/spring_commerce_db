--liquibase formatted sql

--changeset rahul:018-create-orders
CREATE TABLE orders (
                        id BIGSERIAL PRIMARY KEY,
                        order_code VARCHAR(40) NOT NULL,
                        user_id UUID,
                        session_id VARCHAR(100),
                        customer_name VARCHAR(150),
                        customer_phone VARCHAR(30),
                        customer_email VARCHAR(180),
                        currency_code CHAR(3) NOT NULL,
                        subtotal_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                        discount_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                        tax_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                        shipping_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                        grand_total_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                        status VARCHAR(40) NOT NULL DEFAULT 'PENDING_PAYMENT',
                        notes TEXT,
                        created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
                        updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
                        created_by VARCHAR(100) DEFAULT 'SYSTEM',
                        updated_by VARCHAR(100),
                        CONSTRAINT fk_orders_user
                            FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
                        CONSTRAINT uk_orders_order_code
                            UNIQUE (order_code),
                        CONSTRAINT chk_orders_status
                            CHECK (status IN ('PENDING_PAYMENT', 'PAYMENT_SUBMITTED', 'PAYMENT_VERIFIED', 'PAYMENT_REJECTED', 'PROCESSING', 'COMPLETED', 'CANCELLED')),
                        CONSTRAINT chk_orders_owner_present
                            CHECK (user_id IS NOT NULL OR session_id IS NOT NULL),
                        CONSTRAINT chk_orders_currency_uppercase
                            CHECK (currency_code = UPPER(currency_code)),
                        CONSTRAINT chk_orders_subtotal_non_negative
                            CHECK (subtotal_amount >= 0),
                        CONSTRAINT chk_orders_discount_non_negative
                            CHECK (discount_amount >= 0),
                        CONSTRAINT chk_orders_tax_non_negative
                            CHECK (tax_amount >= 0),
                        CONSTRAINT chk_orders_shipping_non_negative
                            CHECK (shipping_amount >= 0),
                        CONSTRAINT chk_orders_grand_total_non_negative
                            CHECK (grand_total_amount >= 0)
);

--changeset rahul:018-create-orders-order-code-index
CREATE INDEX idx_orders_order_code ON orders(order_code);

--changeset rahul:018-create-orders-user-index
CREATE INDEX idx_orders_user_id ON orders(user_id);

--changeset rahul:018-create-orders-session-index
CREATE INDEX idx_orders_session_id ON orders(session_id);

--changeset rahul:018-create-orders-status-index
CREATE INDEX idx_orders_status ON orders(status);
