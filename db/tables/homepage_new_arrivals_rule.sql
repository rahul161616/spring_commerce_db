--liquibase formatted sql

--changeset rahul:015-create-homepage-new-arrivals-rule
CREATE TABLE IF NOT EXISTS homepage_new_arrivals_rule (
    id BIGSERIAL PRIMARY KEY,
    limit_count INTEGER NOT NULL DEFAULT 3,
    category_id BIGINT,
    tag_id BIGINT,
    only_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    created_by VARCHAR(100),
    updated_by VARCHAR(100),
    CONSTRAINT fk_homepage_new_arrivals_rule_category FOREIGN KEY (category_id) REFERENCES categories (id),
    CONSTRAINT fk_homepage_new_arrivals_rule_tag FOREIGN KEY (tag_id) REFERENCES tags (id),
    CONSTRAINT chk_homepage_new_arrivals_rule_limit_count CHECK (limit_count > 0)
);

CREATE INDEX IF NOT EXISTS idx_homepage_new_arrivals_rule_active ON homepage_new_arrivals_rule (is_active);
