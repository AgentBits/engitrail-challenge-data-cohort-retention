-- A small made-up shop's customers and their orders.
CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  name        TEXT NOT NULL,
  email       TEXT NOT NULL
);

CREATE TABLE orders (
  order_id    INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers (customer_id),
  ordered_at  TEXT NOT NULL,        -- ISO 8601, always UTC: 'YYYY-MM-DDTHH:MM:SSZ'
  status      TEXT NOT NULL,        -- 'completed' or 'cancelled'
  total_cents INTEGER NOT NULL
);

-- One row: the last complete month of data ('YYYY-MM'). Orders after it are ignored.
CREATE TABLE report_period (
  last_month TEXT NOT NULL
);

INSERT INTO report_period VALUES ('2026-06');

INSERT INTO customers VALUES
  (1,  'Priya Shah',     'priya@example.com'),
  (2,  'Ben Carter',     'ben@example.com'),
  (3,  'Zoe Clarke',     'zoe@example.com'),
  (4,  'Amara Okafor',   'amara@example.com'),
  (5,  'Hugo Martin',    'hugo@example.com'),
  (6,  'Chen Wei',       'chen@example.com'),
  (7,  'Femi Adeyemi',   'femi@example.com'),
  (8,  'Diya Patel',     'diya@example.com'),
  (9,  'Ola Nowak',      'ola@example.com'),
  (10, 'Sam Rivera',     'sam@example.com'),
  (11, 'Lena Fischer',   'lena@example.com'),
  (12, 'Tom Becker',     'tom@example.com'),
  (13, 'Ines Costa',     'ines@example.com'),
  (14, 'Kofi Mensah',    'kofi@example.com'),
  (15, 'Maya Lindqvist', 'maya@example.com');

INSERT INTO orders VALUES
  (1,  1,  '2025-12-03T10:00:00Z', 'completed', 2500),
  (2,  2,  '2025-12-14T18:20:00Z', 'completed', 4200),
  (3,  3,  '2025-12-31T23:59:59Z', 'completed', 1800),
  (4,  6,  '2025-12-20T09:00:00Z', 'cancelled', 3000),
  (5,  1,  '2026-01-08T12:00:00Z', 'completed', 1500),
  (6,  2,  '2026-01-22T08:30:00Z', 'completed', 3300),
  (7,  4,  '2026-01-02T00:00:01Z', 'completed', 5100),
  (8,  5,  '2026-01-15T14:00:00Z', 'completed', 2200),
  (9,  6,  '2026-01-28T16:10:00Z', 'completed', 2900),
  (10, 1,  '2026-02-03T10:00:00Z', 'completed', 1200),
  (11, 1,  '2026-02-25T19:45:00Z', 'completed', 900),
  (12, 4,  '2026-02-11T11:11:00Z', 'completed', 4000),
  (13, 7,  '2026-02-05T09:30:00Z', 'completed', 2600),
  (14, 8,  '2026-02-27T21:00:00Z', 'completed', 3100),
  (15, 2,  '2026-03-09T13:00:00Z', 'completed', 2800),
  (16, 4,  '2026-03-01T08:00:00Z', 'completed', 3600),
  (17, 5,  '2026-03-18T15:00:00Z', 'completed', 1900),
  (18, 7,  '2026-03-30T17:30:00Z', 'completed', 2100),
  (19, 8,  '2026-03-04T10:15:00Z', 'completed', 2700),
  (20, 9,  '2026-03-12T12:00:00Z', 'completed', 1600),
  (21, 1,  '2026-04-16T10:00:00Z', 'completed', 2000),
  (22, 5,  '2026-04-21T11:00:00Z', 'cancelled', 1400),
  (23, 10, '2026-05-06T09:00:00Z', 'completed', 3500),
  (24, 11, '2026-05-19T20:00:00Z', 'completed', 2400),
  (25, 13, '2026-05-23T10:00:00Z', 'cancelled', 1700),
  (26, 1,  '2026-06-02T10:00:00Z', 'completed', 1100),
  (27, 4,  '2026-06-10T10:00:00Z', 'completed', 4400),
  (28, 8,  '2026-06-12T14:00:00Z', 'completed', 2300),
  (29, 9,  '2026-06-28T16:00:00Z', 'completed', 1500),
  (30, 10, '2026-06-05T08:00:00Z', 'completed', 3000),
  (31, 12, '2026-06-30T23:00:00Z', 'completed', 2600),
  (32, 3,  '2026-07-01T00:30:00Z', 'completed', 1900),
  (33, 14, '2026-07-03T10:00:00Z', 'completed', 2200);
