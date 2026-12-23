CREATE TABLE categories (
    id VARCHAR(36) PRIMARY KEY,
    parent_id VARCHAR(36),
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(180) NOT NULL UNIQUE,
    description VARCHAR(500),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_categories_parent
        FOREIGN KEY (parent_id) REFERENCES categories(id),
    INDEX idx_categories_parent (parent_id, deleted)
);

CREATE TABLE products (
    id VARCHAR(36) PRIMARY KEY,
    category_id VARCHAR(36) NOT NULL,
    name VARCHAR(200) NOT NULL,
    slug VARCHAR(220) NOT NULL UNIQUE,
    description TEXT,
    brand VARCHAR(120),
    status VARCHAR(30) NOT NULL DEFAULT 'DRAFT',

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories(id),
    INDEX idx_products_category_status (category_id, status, deleted)
);

CREATE TABLE product_versions (
    id VARCHAR(36) PRIMARY KEY,
    product_id VARCHAR(36) NOT NULL,
    version_number INT NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'DRAFT',
    effective_from DATETIME(6),
    effective_until DATETIME(6),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_product_versions_product
        FOREIGN KEY (product_id) REFERENCES products(id),
    CONSTRAINT uk_product_version_number
        UNIQUE (product_id, version_number),
    INDEX idx_product_versions_product (product_id, deleted)
);

CREATE TABLE product_variants (
    id VARCHAR(36) PRIMARY KEY,
    product_id VARCHAR(36) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    barcode VARCHAR(100) UNIQUE,
    status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_product_variants_product
        FOREIGN KEY (product_id) REFERENCES products(id),
    INDEX idx_product_variants_product (product_id, deleted)
);

CREATE TABLE variant_versions (
    id VARCHAR(36) PRIMARY KEY,
    product_variant_id VARCHAR(36) NOT NULL,
    version_number INT NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'VND',
    weight_grams INT,
    status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    effective_from DATETIME(6),
    effective_until DATETIME(6),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_variant_versions_variant
        FOREIGN KEY (product_variant_id) REFERENCES product_variants(id),
    CONSTRAINT uk_variant_version_number
        UNIQUE (product_variant_id, version_number),
    INDEX idx_variant_versions_variant (product_variant_id, deleted)
);

CREATE TABLE variant_attributes (
    id VARCHAR(36) PRIMARY KEY,
    variant_version_id VARCHAR(36) NOT NULL,
    attribute_name VARCHAR(100) NOT NULL,
    attribute_value VARCHAR(255) NOT NULL,

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_variant_attributes_version
        FOREIGN KEY (variant_version_id) REFERENCES variant_versions(id),
    CONSTRAINT uk_variant_version_attribute
        UNIQUE (variant_version_id, attribute_name),
    INDEX idx_variant_attributes_version (variant_version_id, deleted)
);

CREATE TABLE inventories (
    id VARCHAR(36) PRIMARY KEY,
    product_variant_id VARCHAR(36) NOT NULL UNIQUE,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 0,

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_inventories_variant
        FOREIGN KEY (product_variant_id) REFERENCES product_variants(id),
    CONSTRAINT chk_inventory_quantities
        CHECK (quantity_on_hand >= 0 AND quantity_reserved >= 0 AND reorder_level >= 0)
);

CREATE TABLE promotions (
    id VARCHAR(36) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    promotion_type VARCHAR(30) NOT NULL,
    start_at DATETIME(6) NOT NULL,
    end_at DATETIME(6) NOT NULL,
    priority INT NOT NULL DEFAULT 0,
    status VARCHAR(30) NOT NULL DEFAULT 'DRAFT',

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT chk_promotion_dates CHECK (end_at > start_at),
    CONSTRAINT chk_promotion_type CHECK (promotion_type IN ('NORMAL', 'FLASH_SALE')),
    INDEX idx_promotions_type_status_period (promotion_type, status, start_at, end_at, deleted)
);

CREATE TABLE promotion_items (
    id VARCHAR(36) PRIMARY KEY,
    promotion_id VARCHAR(36) NOT NULL,
    product_variant_id VARCHAR(36) NOT NULL,
    discount_type VARCHAR(30) NOT NULL,
    discount_value DECIMAL(19,2) NOT NULL,
    max_discount_amount DECIMAL(19,2),
    stock_limit INT,
    sold_quantity INT NOT NULL DEFAULT 0,
    max_quantity_per_user INT,
    lock_version BIGINT NOT NULL DEFAULT 0,

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_promotion_items_promotion
        FOREIGN KEY (promotion_id) REFERENCES promotions(id),
    CONSTRAINT fk_promotion_items_variant
        FOREIGN KEY (product_variant_id) REFERENCES product_variants(id),
    CONSTRAINT chk_promotion_item_discount CHECK (discount_value >= 0),
    CONSTRAINT chk_promotion_item_limits
        CHECK (sold_quantity >= 0
            AND (stock_limit IS NULL OR stock_limit >= sold_quantity)
            AND (max_quantity_per_user IS NULL OR max_quantity_per_user > 0)
            AND (max_discount_amount IS NULL OR max_discount_amount >= 0)),
    UNIQUE KEY uk_promotion_variant (promotion_id, product_variant_id),
    INDEX idx_promotion_items_variant (product_variant_id, deleted)
);
