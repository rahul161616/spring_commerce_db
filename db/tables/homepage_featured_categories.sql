--liquibase formatted sql

--changeset rahul:013-create-homepage-featured-categories
CREATE TABLE IF NOT EXISTS homepage_featured_categories (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    caption VARCHAR(220),
    image_url TEXT,
    emphasis VARCHAR(20) NOT NULL DEFAULT 'REGULAR',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    created_by VARCHAR(100),
    updated_by VARCHAR(100),
    CONSTRAINT fk_homepage_featured_categories_category FOREIGN KEY (category_id) REFERENCES categories (id),
    CONSTRAINT chk_homepage_featured_categories_emphasis CHECK (emphasis IN ('LARGE', 'REGULAR', 'WIDE'))
);

CREATE INDEX IF NOT EXISTS idx_homepage_featured_categories_active_order ON homepage_featured_categories (is_active, display_order);
CREATE INDEX IF NOT EXISTS idx_homepage_featured_categories_category_id ON homepage_featured_categories (category_id);
