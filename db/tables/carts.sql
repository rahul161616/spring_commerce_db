--liquibase formatted sql

--changeset rahul:016-create-carts
CREATE TABLE carts (
                       id BIGSERIAL PRIMARY KEY,
                       user_id UUID,
                       session_id VARCHAR(100),
                       status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
                       currency_code CHAR(3) NOT NULL,
                       item_count INTEGER NOT NULL DEFAULT 0,
                       subtotal_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                       discount_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                       tax_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                       shipping_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                       grand_total_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                       version BIGINT NOT NULL DEFAULT 0,
                       expires_at TIMESTAMPTZ,
                       merged_into_cart_id BIGINT,
                       created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
                       updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
                       created_by VARCHAR(100) DEFAULT 'SYSTEM',
                       updated_by VARCHAR(100),
                       CONSTRAINT fk_carts_user
                           FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
                       CONSTRAINT fk_carts_merged_into_cart
                           FOREIGN KEY (merged_into_cart_id) REFERENCES carts(id) ON DELETE SET NULL,
                       CONSTRAINT chk_carts_status
                           CHECK (status IN ('ACTIVE', 'LOCKED', 'CONVERTED', 'ABANDONED', 'EXPIRED', 'MERGED')),
                       CONSTRAINT chk_carts_owner_present
                           CHECK (user_id IS NOT NULL OR session_id IS NOT NULL),
                       CONSTRAINT chk_carts_currency_uppercase
                           CHECK (currency_code = UPPER(currency_code)),
                       CONSTRAINT chk_carts_item_count_non_negative
                           CHECK (item_count >= 0),
                       CONSTRAINT chk_carts_subtotal_non_negative
                           CHECK (subtotal_amount >= 0),
                       CONSTRAINT chk_carts_discount_non_negative
                           CHECK (discount_amount >= 0),
                       CONSTRAINT chk_carts_tax_non_negative
                           CHECK (tax_amount >= 0),
                       CONSTRAINT chk_carts_shipping_non_negative
                           CHECK (shipping_amount >= 0),
                       CONSTRAINT chk_carts_grand_total_non_negative
                           CHECK (grand_total_amount >= 0),
                       CONSTRAINT chk_carts_version_non_negative
                           CHECK (version >= 0)
);

--changeset rahul:016-create-carts-user-index
CREATE INDEX idx_carts_user_id ON carts(user_id);

--changeset rahul:016-create-carts-session-index
CREATE INDEX idx_carts_session_id ON carts(session_id);

--changeset rahul:016-create-carts-status-index
CREATE INDEX idx_carts_status ON carts(status);

--changeset rahul:016-create-carts-expires-index
CREATE INDEX idx_carts_expires_at ON carts(expires_at);

--changeset rahul:016-create-carts-user-active-unique
CREATE UNIQUE INDEX uk_carts_user_active
    ON carts(user_id)
    WHERE user_id IS NOT NULL AND status = 'ACTIVE';

--changeset rahul:016-create-carts-session-active-unique
CREATE UNIQUE INDEX uk_carts_session_active
    ON carts(session_id)
    WHERE session_id IS NOT NULL AND status = 'ACTIVE';
