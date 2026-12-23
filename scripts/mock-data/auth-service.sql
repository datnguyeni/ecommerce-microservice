-- Run against auth_db after Flyway has created the schema.
-- Demo login: demo.customer@example.com / password
START TRANSACTION;

INSERT INTO roles (id, code, name, description)
VALUES ('a0000000-0000-4000-8000-000000000001', 'CUSTOMER', 'Customer', 'Demo customer role');

INSERT INTO accounts
    (id, email, password_hash, full_name, phone, status, email_verified)
VALUES ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'demo.customer@example.com',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'Nguyen Van An', '0900000001', 'ACTIVE', TRUE);

INSERT INTO account_roles (id, account_id, role_id)
VALUES ('a1000000-0000-4000-8000-000000000001',
        'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
        'a0000000-0000-4000-8000-000000000001');

COMMIT;
