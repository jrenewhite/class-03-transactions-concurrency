-- Datos base para la Clase 03.
-- Escenario: TiendaBrava.

BEGIN;

TRUNCATE TABLE
  shipments,
  payments,
  order_items,
  orders,
  inventory,
  products,
  customers
RESTART IDENTITY CASCADE;

INSERT INTO customers (customer_id, full_name, email, segment, created_at) VALUES
  (1, 'Ana Cruz', 'ana.cruz@example.com', 'retail', '2026-01-10'),
  (2, 'Bruno Rios', 'bruno.rios@example.com', 'retail', '2026-02-11'),
  (3, 'Carla Vega', 'carla.vega@example.com', 'b2b', '2026-03-07');

INSERT INTO products (product_id, product_name, category, base_price, active) VALUES
  (1, 'Laptop Brava 13', 'hardware', 1250.00, TRUE),
  (2, 'Mouse Brava Pro', 'accessories', 35.00, TRUE),
  (3, 'Dock USB-C', 'accessories', 85.00, TRUE),
  (4, 'Monitor 24', 'hardware', 210.00, TRUE),
  (5, 'Silla Ejecutiva', 'furniture', 320.00, TRUE);

INSERT INTO inventory (inventory_id, product_id, available_units, reserved_units) VALUES
  (1, 1, 3, 0),
  (2, 2, 10, 0),
  (3, 3, 4, 0),
  (4, 4, 2, 0),
  (5, 5, 1, 0);

INSERT INTO orders (order_id, customer_id, order_date, status, order_total) VALUES
  (1001, 1, '2026-06-01', 'created', 1285.00),
  (1002, 2, '2026-06-01', 'paid', 210.00),
  (1003, 3, '2026-06-02', 'preparing', 355.00),
  (1004, 1, '2026-06-02', 'shipped', 320.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, line_total) VALUES
  (1, 1001, 1, 1, 1250.00, 1250.00),
  (2, 1001, 2, 1, 35.00, 35.00),
  (3, 1002, 4, 1, 210.00, 210.00),
  (4, 1003, 5, 1, 320.00, 320.00),
  (5, 1003, 2, 1, 35.00, 35.00),
  (6, 1004, 5, 1, 320.00, 320.00);

INSERT INTO payments (payment_id, order_id, payment_date, payment_status, payment_method, amount) VALUES
  (1, 1001, NULL, 'pending', 'card', 1285.00),
  (2, 1002, '2026-06-01 11:30:00', 'confirmed', 'transfer', 210.00),
  (3, 1003, '2026-06-02 09:15:00', 'confirmed', 'card', 355.00),
  (4, 1004, '2026-06-02 10:20:00', 'confirmed', 'card', 320.00);

INSERT INTO shipments (shipment_id, order_id, shipment_date, shipment_status, carrier, tracking_code) VALUES
  (1, 1001, NULL, 'pending', NULL, NULL),
  (2, 1002, NULL, 'pending', NULL, NULL),
  (3, 1003, '2026-06-02 10:00:00', 'prepared', 'DHL', NULL),
  (4, 1004, '2026-06-02 14:00:00', 'in_transit', 'FedEx', 'TB-1004-FX');

COMMIT;
