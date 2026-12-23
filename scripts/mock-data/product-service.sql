-- Run against product_db after Flyway has created the schema.
START TRANSACTION;

INSERT INTO categories (id, name, slug, description)
VALUES ('00000000-0000-4000-8000-000000000001', 'Thoi trang', 'thoi-trang', 'Demo category');

INSERT INTO products (id, category_id, name, slug, description, brand, status)
VALUES ('10000000-0000-4000-8000-000000000001',
        '00000000-0000-4000-8000-000000000001',
        'Ao thun cotton basic', 'ao-thun-cotton-basic',
        'Ao thun cotton dung hang ngay', 'Demo Brand', 'ACTIVE');

INSERT INTO product_versions
    (id, product_id, version_number, name, description, status, effective_from, effective_until)
VALUES
    ('20000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000001',
     1, 'Ao thun cotton basic (cu)', 'Phien ban cu', 'ARCHIVED',
     '2025-01-01 00:00:00', '2025-12-31 23:59:59'),
    ('20000000-0000-4000-8000-000000000002', '10000000-0000-4000-8000-000000000001',
     2, 'Ao thun cotton basic', 'Cotton 100%, form regular', 'ACTIVE',
     '2026-01-01 00:00:00', NULL);

INSERT INTO product_variants (id, product_id, sku, name, barcode, status)
VALUES
    ('30000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000001',
     'TS-BASIC-BLK-M', 'Den / M', '8930000000011', 'ACTIVE'),
    ('30000000-0000-4000-8000-000000000002', '10000000-0000-4000-8000-000000000001',
     'TS-BASIC-WHT-S', 'Trang / S', '8930000000028', 'ACTIVE');

INSERT INTO variant_versions
    (id, product_variant_id, version_number, price, currency, weight_grams, status, effective_from, effective_until)
VALUES
    ('40000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000001',
     1, 279000.00, 'VND', 180, 'ARCHIVED', '2025-01-01 00:00:00', '2025-12-31 23:59:59'),
    ('40000000-0000-4000-8000-000000000002', '30000000-0000-4000-8000-000000000001',
     2, 299000.00, 'VND', 180, 'ACTIVE', '2026-01-01 00:00:00', NULL),
    ('40000000-0000-4000-8000-000000000003', '30000000-0000-4000-8000-000000000002',
     1, 249000.00, 'VND', 160, 'ACTIVE', '2026-01-01 00:00:00', NULL);

INSERT INTO variant_attributes (id, variant_version_id, attribute_name, attribute_value)
VALUES
    ('50000000-0000-4000-8000-000000000001', '40000000-0000-4000-8000-000000000002', 'color', 'Den'),
    ('50000000-0000-4000-8000-000000000002', '40000000-0000-4000-8000-000000000002', 'size', 'M'),
    ('50000000-0000-4000-8000-000000000003', '40000000-0000-4000-8000-000000000003', 'color', 'Trang'),
    ('50000000-0000-4000-8000-000000000004', '40000000-0000-4000-8000-000000000003', 'size', 'S');

INSERT INTO inventories (id, product_variant_id, quantity_on_hand, quantity_reserved, reorder_level)
VALUES
    ('60000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000001', 100, 5, 10),
    ('60000000-0000-4000-8000-000000000002', '30000000-0000-4000-8000-000000000002', 60, 2, 8);

INSERT INTO promotions (id, name, description, promotion_type, start_at, end_at, priority, status)
VALUES ('70000000-0000-4000-8000-000000000001', 'Demo sale', 'Khuyen mai demo', 'NORMAL',
        '2026-12-01 00:00:00', '2026-12-31 23:59:59', 1, 'ACTIVE');

INSERT INTO promotion_items
    (id, promotion_id, product_variant_id, discount_type, discount_value,
     max_discount_amount, stock_limit, sold_quantity, max_quantity_per_user)
VALUES ('80000000-0000-4000-8000-000000000001', '70000000-0000-4000-8000-000000000001',
        '30000000-0000-4000-8000-000000000001', 'PERCENTAGE', 10.00,
        50000.00, 50, 0, 3);

COMMIT;
