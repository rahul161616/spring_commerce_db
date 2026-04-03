--liquibase formatted sql

--changeset codex:auth-role-seed-001
INSERT INTO roles (name, description)
SELECT 'ADMIN', 'Administrative access'
WHERE NOT EXISTS (
    SELECT 1 FROM roles WHERE name = 'ADMIN'
);

--changeset codex:auth-role-seed-002
INSERT INTO roles (name, description)
SELECT 'CUSTOMER', 'Customer storefront access'
WHERE NOT EXISTS (
    SELECT 1 FROM roles WHERE name = 'CUSTOMER'
);
