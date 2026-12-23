# Mock data

Run each script against its service database after Flyway has created the schema:

1. `auth-service.sql` on `auth_db`
2. `product-service.sql` on `product_db`
3. `order-service.sql` on `order_db`

The order script reuses the account ID from the auth script and product/version IDs from the product script. Demo account: `demo.customer@example.com`, password: `password`.
