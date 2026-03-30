--liquibase formatted sql

--changeset rahul:014-create-homepage-trending-products
CREATE TABLE IF NOT EXISTS homepage_trending_products (
    id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    label VARCHAR(120),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    created_by VARCHAR(100),
    updated_by VARCHAR(100),
    CONSTRAINT fk_homepage_trending_products_product FOREIGN KEY (product_id) REFERENCES products (id)
);

CREATE INDEX IF NOT EXISTS idx_homepage_trending_products_active_order ON homepage_trending_products (is_active, display_order);
CREATE INDEX IF NOT EXISTS idx_homepage_trending_products_product_id ON homepage_trending_products (product_id);
