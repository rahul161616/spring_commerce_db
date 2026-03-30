--liquibase formatted sql

--changeset rahul:012-create-homepage-settings
CREATE TABLE IF NOT EXISTS homepage_settings (
    id BIGSERIAL PRIMARY KEY,
    quote_text VARCHAR(400),
    quote_caption VARCHAR(180),
    newsletter_title VARCHAR(220),
    newsletter_description TEXT,
    newsletter_cta_label VARCHAR(120),
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    created_by VARCHAR(100),
    updated_by VARCHAR(100)
);
