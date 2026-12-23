CREATE TABLE carts (
    id VARCHAR(36) PRIMARY KEY,
    account_id VARCHAR(36) NOT NULL,

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    INDEX idx_carts_account (account_id, deleted)
);

CREATE TABLE cart_items (
    id VARCHAR(36) PRIMARY KEY,
    cart_id VARCHAR(36) NOT NULL,
    product_variant_id VARCHAR(36) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    unit_price DECIMAL(19,2) NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'VND',

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_cart_items_cart
        FOREIGN KEY (cart_id) REFERENCES carts(id),
    CONSTRAINT chk_cart_item_values CHECK (quantity > 0 AND unit_price >= 0),
    CONSTRAINT uk_cart_item_variant UNIQUE (cart_id, product_variant_id),
    INDEX idx_cart_items_cart (cart_id, deleted),
    INDEX idx_cart_items_variant (product_variant_id)
);

CREATE TABLE orders (
    id VARCHAR(36) PRIMARY KEY,
    account_id VARCHAR(36) NOT NULL,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    subtotal DECIMAL(19,2) NOT NULL DEFAULT 0,
    discount_total DECIMAL(19,2) NOT NULL DEFAULT 0,
    shipping_fee DECIMAL(19,2) NOT NULL DEFAULT 0,
    grand_total DECIMAL(19,2) NOT NULL DEFAULT 0,
    currency CHAR(3) NOT NULL DEFAULT 'VND',
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    note VARCHAR(1000),
    placed_at DATETIME(6),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT chk_order_amounts
        CHECK (subtotal >= 0 AND discount_total >= 0
            AND shipping_fee >= 0 AND grand_total >= 0),
    INDEX idx_orders_account_status (account_id, status, deleted),
    INDEX idx_orders_placed_at (placed_at)
);

CREATE TABLE order_items (
    id VARCHAR(36) PRIMARY KEY,
    order_id VARCHAR(36) NOT NULL,
    product_variant_id VARCHAR(36) NOT NULL,
    product_version_id VARCHAR(36) NOT NULL,
    variant_version_id VARCHAR(36) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    variant_name VARCHAR(255),
    sku VARCHAR(100),
    quantity INT NOT NULL,
    unit_price DECIMAL(19,2) NOT NULL,
    discount_amount DECIMAL(19,2) NOT NULL DEFAULT 0,
    line_total DECIMAL(19,2) NOT NULL,

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT chk_order_item_amounts
        CHECK (quantity > 0 AND unit_price >= 0
            AND discount_amount >= 0 AND line_total >= 0),
    INDEX idx_order_items_order (order_id, deleted),
    INDEX idx_order_items_variant (product_variant_id),
    INDEX idx_order_items_product_version (product_version_id),
    INDEX idx_order_items_variant_version (variant_version_id)
);

CREATE TABLE order_addresses (
    id VARCHAR(36) PRIMARY KEY,
    order_id VARCHAR(36) NOT NULL UNIQUE,
    recipient_name VARCHAR(150) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    country VARCHAR(100) NOT NULL DEFAULT 'Vietnam',
    province VARCHAR(150) NOT NULL,
    district VARCHAR(150) NOT NULL,
    ward VARCHAR(150),
    address_line VARCHAR(500) NOT NULL,
    postal_code VARCHAR(20),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_order_addresses_order
        FOREIGN KEY (order_id) REFERENCES orders(id)
);

CREATE TABLE order_status_histories (
    id VARCHAR(36) PRIMARY KEY,
    order_id VARCHAR(36) NOT NULL,
    from_status VARCHAR(30),
    to_status VARCHAR(30) NOT NULL,
    changed_by VARCHAR(36),
    reason VARCHAR(500),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_order_status_histories_order
        FOREIGN KEY (order_id) REFERENCES orders(id),
    INDEX idx_order_status_histories_order (order_id, created_at)
);

CREATE TABLE payments (
    id VARCHAR(36) PRIMARY KEY,
    order_id VARCHAR(36) NOT NULL,
    amount DECIMAL(19,2) NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'VND',
    payment_method VARCHAR(50) NOT NULL,
    provider VARCHAR(80),
    transaction_id VARCHAR(150),
    idempotency_key VARCHAR(100) UNIQUE,
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    paid_at DATETIME(6),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by VARCHAR(36),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    updated_by VARCHAR(36),
    deleted TINYINT(1) NOT NULL DEFAULT 0,

    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT chk_payment_amount CHECK (amount >= 0),
    INDEX idx_payments_order_status (order_id, status, deleted),
    INDEX idx_payments_provider_transaction (provider, transaction_id)
);
