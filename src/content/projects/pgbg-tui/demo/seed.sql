CREATE TABLE customers (id serial PRIMARY KEY, name text NOT NULL, city text NOT NULL);

CREATE TABLE orders (
  id serial PRIMARY KEY,
  customer_id int NOT NULL REFERENCES customers (id),
  day date NOT NULL,
  total numeric(8, 2) NOT NULL
);

INSERT INTO customers (name, city) VALUES
  ('Ada Lin', 'Lyon'),
  ('Bo Marsh', 'Oslo'),
  ('Cy Vale', 'Porto'),
  ('Di Roux', 'Lyon'),
  ('Eli Stone', 'Oslo');

INSERT INTO orders (customer_id, day, total)
SELECT 1 + (n * 7 + week.day_number) % 5, DATE '2026-03-02' + (week.day_number - 1)::int, 20 + (n * 37) % 180
FROM unnest(ARRAY[18, 24, 21, 30, 27, 12, 9]) WITH ORDINALITY AS week (orders, day_number)
CROSS JOIN LATERAL generate_series(1, week.orders) AS n;
