--liquibase formatted sql

--changeset codex:auth-constraints-001
ALTER TABLE roles
    ALTER COLUMN name SET NOT NULL;

--changeset codex:auth-constraints-002
ALTER TABLE users
    ADD CONSTRAINT uk_users_email UNIQUE (email);

--changeset codex:auth-constraints-003
ALTER TABLE roles
    ADD CONSTRAINT uk_roles_name UNIQUE (name);
