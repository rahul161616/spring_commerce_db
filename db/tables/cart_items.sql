--liquibase formatted sql

--changeset rahul:017-create-cart-items
CREATE TABLE cart_items (
                            id BIGSERIAL PRIMARY KEY,
                            cart_id BIGINT NOT NULL,
                            product_id BIGINT NOT NULL,
                            status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
                            quantity INTEGER NOT NULL,
                            currency_code CHAR(3) NOT NULL,
                            product_name_snapshot VARCHAR(200) NOT NULL,
                            product_slug_snapshot VARCHAR(220) NOT NULL,
                            sku_snapshot VARCHAR(120),
                            unit_price_snapshot NUMERIC(15,2) NOT NULL,
                            compare_at_snapshot NUMERIC(15,2),
                            line_subtotal_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                            line_discount_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                            line_total_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                            created_at TIMESTAMP DEFAULT NOW(),
                            updated_at TIMESTAMP DEFAULT NOW(),
                            created_by VARCHAR(100) DEFAULT 'SYSTEM',
                            updated_by VARCHAR(100),
                            CONSTRAINT fk_cart_items_cart
                                FOREIGN KEY (cart_id) REFERENCES carts(id) ON DELETE CASCADE,
                            CONSTRAINT fk_cart_items_product
                                FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT,
                            CONSTRAINT chk_cart_items_status
                                CHECK (status IN ('ACTIVE', 'INVALID', 'REMOVED')),
                            CONSTRAINT chk_cart_items_quantity_positive
                                CHECK (quantity > 0),
                            CONSTRAINT chk_cart_items_currency_uppercase
                                CHECK (currency_code = UPPER(currency_code)),
                            CONSTRAINT chk_cart_items_unit_price_non_negative
                                CHECK (unit_price_snapshot >= 0),
                            CONSTRAINT chk_cart_items_compare_at_non_negative
                                CHECK (compare_at_snapshot IS NULL OR compare_at_snapshot >= 0),
                            CONSTRAINT chk_cart_items_line_subtotal_non_negative
                                CHECK (line_subtotal_amount >= 0),
                            CONSTRAINT chk_cart_items_line_discount_non_negative
                                CHECK (line_discount_amount >= 0),
                            CONSTRAINT chk_cart_items_line_total_non_negative
                                CHECK (line_total_amount >= 0),
                            CONSTRAINT uk_cart_items_cart_product UNIQUE (cart_id, product_id)
);

--changeset rahul:017-create-cart-items-cart-index
CREATE INDEX idx_cart_items_cart_id ON cart_items(cart_id);

--changeset rahul:017-create-cart-items-product-index
CREATE INDEX idx_cart_items_product_id ON cart_items(product_id);

--changeset rahul:017-create-cart-items-status-index
CREATE INDEX idx_cart_items_status ON cart_items(status);
