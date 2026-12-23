-- Run against order_db after Flyway has created the schema.
-- account_id matches scripts/mock-data/auth-service.sql.
-- Product variant/version IDs match scripts/mock-data/product-service.sql.
START TRANSACTION;

INSERT INTO carts (id, account_id)
VALUES ('90000000-0000-4000-8000-000000000001', 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa');

INSERT INTO cart_items (id, cart_id, product_variant_id, quantity, unit_price, currency)
VALUES
    ('91000000-0000-4000-8000-000000000001', '90000000-0000-4000-8000-000000000001',
     '30000000-0000-4000-8000-000000000001', 2, 299000.00, 'VND'),
    ('91000000-0000-4000-8000-000000000002', '90000000-0000-4000-8000-000000000001',
     '30000000-0000-4000-8000-000000000002', 1, 249000.00, 'VND');

INSERT INTO orders
    (id, account_id, order_number, subtotal, discount_total, shipping_fee, grand_total,
     currency, status, note, placed_at)
VALUES ('92000000-0000-4000-8000-000000000001', 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
        'ORD-DEMO-20261223-0001', 847000.00, 20000.00, 30000.00, 857000.00,
        'VND', 'PENDING', 'Mock order for local development', '2026-12-23 10:00:00');

INSERT INTO order_items
    (id, order_id, product_variant_id, product_version_id, variant_version_id,
     product_name, variant_name, sku, quantity, unit_price, discount_amount, line_total)
VALUES
    ('93000000-0000-4000-8000-000000000001', '92000000-0000-4000-8000-000000000001',
     '30000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000002',
     '40000000-0000-4000-8000-000000000002', 'Ao thun cotton basic', 'Den / M',
     'TS-BASIC-BLK-M', 2, 299000.00, 20000.00, 578000.00),
    ('93000000-0000-4000-8000-000000000002', '92000000-0000-4000-8000-000000000001',
     '30000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000002',
     '40000000-0000-4000-8000-000000000003', 'Ao thun cotton basic', 'Trang / S',
     'TS-BASIC-WHT-S', 1, 249000.00, 0.00, 249000.00);

INSERT INTO order_addresses
    (id, order_id, recipient_name, phone, country, province, district, ward, address_line, postal_code)
VALUES ('94000000-0000-4000-8000-000000000001', '92000000-0000-4000-8000-000000000001',
        'Nguyen Van An', '0900000001', 'Vietnam', 'Ho Chi Minh City', 'District 1',
        'Ben Nghe', '123 Nguyen Hue', '700000');

INSERT INTO order_status_histories (id, order_id, from_status, to_status, changed_by, reason)
VALUES ('95000000-0000-4000-8000-000000000001', '92000000-0000-4000-8000-000000000001',
        NULL, 'PENDING', 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'Order created');

INSERT INTO payments
    (id, order_id, amount, currency, payment_method, provider, idempotency_key, status)
VALUES ('96000000-0000-4000-8000-000000000001', '92000000-0000-4000-8000-000000000001',
        857000.00, 'VND', 'COD', 'INTERNAL', 'demo-order-payment-0001', 'PENDING');

COMMIT;
