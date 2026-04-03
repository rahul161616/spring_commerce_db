--liquibase formatted sql

--changeset rahul:019-create-order-items
CREATE TABLE order_items (
                             id BIGSERIAL PRIMARY KEY,
                             order_id BIGINT NOT NULL,
                             product_id BIGINT,
                             product_name_snapshot VARCHAR(200) NOT NULL,
                             product_slug_snapshot VARCHAR(220) NOT NULL,
                             sku_snapshot VARCHAR(120),
                             quantity INTEGER NOT NULL,
                             unit_price_snapshot NUMERIC(15,2) NOT NULL,
                             compare_at_snapshot NUMERIC(15,2),
                             line_subtotal_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                             line_discount_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                             line_total_amount NUMERIC(15,2) NOT NULL DEFAULT 0,
                             created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
                             updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
                             created_by VARCHAR(100) DEFAULT 'SYSTEM',
                             updated_by VARCHAR(100),
                             CONSTRAINT fk_order_items_order
                                 FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
                             CONSTRAINT fk_order_items_product
                                 FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
                             CONSTRAINT chk_order_items_quantity_positive
                                 CHECK (quantity > 0),
                             CONSTRAINT chk_order_items_unit_price_non_negative
                                 CHECK (unit_price_snapshot >= 0),
                             CONSTRAINT chk_order_items_compare_at_non_negative
                                 CHECK (compare_at_snapshot IS NULL OR compare_at_snapshot >= 0),
                             CONSTRAINT chk_order_items_line_subtotal_non_negative
                                 CHECK (line_subtotal_amount >= 0),
                             CONSTRAINT chk_order_items_line_discount_non_negative
                                 CHECK (line_discount_amount >= 0),
                             CONSTRAINT chk_order_items_line_total_non_negative
                                 CHECK (line_total_amount >= 0)
);

--changeset rahul:019-create-order-items-order-index
CREATE INDEX idx_order_items_order_id ON order_items(order_id);

--changeset rahul:019-create-order-items-product-index
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
