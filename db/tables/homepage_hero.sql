--liquibase formatted sql

--changeset rahul:011-create-homepage-hero
CREATE TABLE IF NOT EXISTS homepage_hero (
    id BIGSERIAL PRIMARY KEY,
    eyebrow VARCHAR(120) NOT NULL,
    title VARCHAR(220) NOT NULL,
    supporting_text TEXT,
    image_url TEXT NOT NULL,
    cta_label VARCHAR(120) NOT NULL,
    cta_href VARCHAR(255) NOT NULL,
    linked_product_id BIGINT,
    linked_category_id BIGINT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    created_by VARCHAR(100),
    updated_by VARCHAR(100),
    CONSTRAINT fk_homepage_hero_product FOREIGN KEY (linked_product_id) REFERENCES products (id),
    CONSTRAINT fk_homepage_hero_category FOREIGN KEY (linked_category_id) REFERENCES categories (id)
);

CREATE INDEX IF NOT EXISTS idx_homepage_hero_active_order ON homepage_hero (is_active, display_order);
CREATE INDEX IF NOT EXISTS idx_homepage_hero_product_id ON homepage_hero (linked_product_id);
CREATE INDEX IF NOT EXISTS idx_homepage_hero_category_id ON homepage_hero (linked_category_id);
