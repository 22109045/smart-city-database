-- ============================================================
-- Smart City Management System - DML (PostgreSQL / Supabase)
-- CMPE343 Database Management Systems
-- Run smart_city_ddl.sql FIRST, then this file.
-- Part A: INSERT sample data   Part B: UPDATE / DELETE examples
-- ============================================================

-- ---------- PART A: INSERT ----------

-- 1. DEPARTMENTS (5)
INSERT INTO departments (department_id, dept_name, budget) VALUES
(1, 'Public Works',         2500000.00),
(2, 'Transportation',       1800000.00),
(3, 'Water and Utilities',  2100000.00),
(4, 'Environment',          950000.00),
(5, 'Public Safety',        3200000.00);

-- 2. EMPLOYEES (10)
INSERT INTO employees (employee_id, department_id, full_name, salary, hire_date) VALUES
(1,  1, 'Murat Kaya',      42000.00, '2018-03-12'),
(2,  1, 'Elif Demir',      38500.00, '2020-07-01'),
(3,  2, 'Hasan Yilmaz',    45000.00, '2017-11-20'),
(4,  2, 'Zeynep Arslan',   39000.00, '2021-02-15'),
(5,  3, 'Omar Haddad',     41000.00, '2019-05-06'),
(6,  3, 'Leila Mansour',   43500.00, '2016-09-30'),
(7,  4, 'Can Ozturk',      36000.00, '2022-01-10'),
(8,  4, 'Selin Aydin',     37500.00, '2021-08-23'),
(9,  5, 'Burak Celik',     47000.00, '2015-04-17'),
(10, 5, 'Aylin Sahin',     44500.00, '2019-12-02');

-- 3. ZONES (4)
INSERT INTO zones (zone_id, zone_name, area_km2, population) VALUES
(1, 'Downtown',            12.50, 45000),
(2, 'Harbor District',      8.75, 28000),
(3, 'University Quarter',   6.20, 32000),
(4, 'Green Hills',         18.40, 15000);

-- 4. CITIZENS (12)
INSERT INTO citizens (citizen_id, zone_id, full_name, email, birth_date, registered_at) VALUES
(1,  1, 'Ahmet Korkmaz',    'ahmet.korkmaz@mail.com',   '1985-04-12', '2022-01-15'),
(2,  1, 'Fatma Ozkan',      'fatma.ozkan@mail.com',     '1990-09-03', '2022-02-20'),
(3,  1, 'Mehmet Tas',       'mehmet.tas@mail.com',      '1978-12-25', '2022-03-05'),
(4,  2, 'Ayse Polat',       'ayse.polat@mail.com',      '1995-06-18', '2022-04-11'),
(5,  2, 'Yusuf Erdem',      'yusuf.erdem@mail.com',     '1982-01-30', '2022-05-22'),
(6,  2, 'Merve Koc',        'merve.koc@mail.com',       '1999-08-09', '2023-01-08'),
(7,  3, 'Emre Gunes',       'emre.gunes@mail.com',      '2001-03-14', '2023-02-17'),
(8,  3, 'Sara Benali',      'sara.benali@mail.com',     '2000-11-27', '2023-03-29'),
(9,  3, 'Karim Nasser',     'karim.nasser@mail.com',    '1998-07-05', '2023-05-10'),
(10, 4, 'Deniz Aksoy',      'deniz.aksoy@mail.com',     '1975-10-21', '2023-06-14'),
(11, 4, 'Naz Yildiz',       'naz.yildiz@mail.com',      '1988-02-16', '2023-07-01'),
(12, 4, 'Ibrahim Cetin',    'ibrahim.cetin@mail.com',   '1969-05-08', '2023-08-19');

-- 5. SERVICE_REQUESTS (12)
INSERT INTO service_requests (request_id, citizen_id, department_id, description, status, created_at) VALUES
(1,  1,  1, 'Large pothole on the main avenue',              'Open',        '2026-11-02 09:15:00'),
(2,  2,  3, 'Water pressure is very low in the building',    'In Progress', '2026-11-05 14:30:00'),
(3,  3,  5, 'Broken streetlight near the market',            'Resolved',    '2026-11-07 20:10:00'),
(4,  4,  2, 'Bus stop shelter is damaged',                   'Open',        '2026-11-10 08:45:00'),
(5,  5,  4, 'Garbage not collected for three days',          'In Progress', '2026-11-12 11:00:00'),
(6,  6,  3, 'Water leak on the sidewalk',                    'Resolved',    '2026-11-15 16:20:00'),
(7,  7,  2, 'Traffic light stuck on red',                    'Closed',      '2026-11-18 07:55:00'),
(8,  8,  1, 'Cracked pavement near the campus entrance',     'Open',        '2026-11-20 13:40:00'),
(9,  9,  4, 'Noise pollution from construction at night',    'In Progress', '2026-11-22 22:05:00'),
(10, 10, 5, 'Request for extra patrols in the neighborhood', 'Open',        '2026-11-25 10:30:00'),
(11, 11, 4, 'Fallen tree blocking the park path',            'Resolved',    '2026-11-28 09:00:00'),
(12, 1,  3, 'Water meter is not working',                    'Open',        '2026-12-01 15:25:00');

-- 6. UTILITY_BILLS (12)
INSERT INTO utility_bills (bill_id, citizen_id, utility_type, amount, due_date, is_paid) VALUES
(1,  1,  'Electricity', 120.50, '2026-11-30', TRUE),
(2,  1,  'Water',        45.00, '2026-12-15', FALSE),
(3,  2,  'Electricity',  98.75, '2026-11-30', TRUE),
(4,  3,  'Gas',          67.20, '2026-12-10', FALSE),
(5,  4,  'Internet',     35.00, '2026-12-05', TRUE),
(6,  5,  'Electricity', 142.30, '2026-12-01', FALSE),
(7,  6,  'Water',        38.90, '2026-12-20', FALSE),
(8,  7,  'Internet',     30.00, '2026-11-25', TRUE),
(9,  8,  'Electricity',  75.40, '2026-12-12', FALSE),
(10, 9,  'Gas',          52.10, '2026-12-18', TRUE),
(11, 10, 'Water',        60.00, '2026-12-22', FALSE),
(12, 12, 'Electricity', 133.80, '2026-12-28', FALSE);

-- 7. SENSORS (8)
INSERT INTO sensors (sensor_id, zone_id, sensor_type, status, installed_on) VALUES
(1, 1, 'Air Quality',  'Active',      '2024-01-15'),
(2, 1, 'Traffic',      'Active',      '2024-02-20'),
(3, 2, 'Water Level',  'Active',      '2024-03-10'),
(4, 2, 'Noise',        'Maintenance', '2024-04-05'),
(5, 3, 'Temperature',  'Active',      '2024-05-18'),
(6, 3, 'Air Quality',  'Active',      '2024-06-01'),
(7, 4, 'Temperature',  'Inactive',    '2024-07-12'),
(8, 4, 'Air Quality',  'Active',      '2024-08-25');

-- 8. SENSOR_READINGS (16)
INSERT INTO sensor_readings (reading_id, sensor_id, reading_value, unit, recorded_at) VALUES
(1,  1, 38.50,  'ug/m3',       '2026-12-01 08:00:00'),
(2,  1, 41.20,  'ug/m3',       '2026-12-01 12:00:00'),
(3,  2, 850.00, 'vehicles/h',  '2026-12-01 08:00:00'),
(4,  2, 1200.00,'vehicles/h',  '2026-12-01 17:00:00'),
(5,  3, 120.00, 'cm',          '2026-12-01 09:00:00'),
(6,  3, 135.50, 'cm',          '2026-12-02 09:00:00'),
(7,  4, 68.00,  'dB',          '2026-11-20 22:00:00'),
(8,  5, 14.30,  'C',           '2026-12-01 10:00:00'),
(9,  5, 12.80,  'C',           '2026-12-02 10:00:00'),
(10, 6, 22.10,  'ug/m3',       '2026-12-01 08:30:00'),
(11, 6, 25.60,  'ug/m3',       '2026-12-02 08:30:00'),
(12, 7, 10.50,  'C',           '2026-10-05 10:00:00'),
(13, 8, 15.40,  'ug/m3',       '2026-12-01 09:30:00'),
(14, 8, 17.90,  'ug/m3',       '2026-12-02 09:30:00'),
(15, 1, 44.70,  'ug/m3',       '2026-12-02 08:00:00'),
(16, 2, 910.00, 'vehicles/h',  '2026-12-02 08:00:00');

-- Re-sync the identity counters so future inserts without an id still work
SELECT setval(pg_get_serial_sequence('departments',      'department_id'), (SELECT MAX(department_id) FROM departments));
SELECT setval(pg_get_serial_sequence('employees',        'employee_id'),   (SELECT MAX(employee_id)   FROM employees));
SELECT setval(pg_get_serial_sequence('zones',            'zone_id'),       (SELECT MAX(zone_id)       FROM zones));
SELECT setval(pg_get_serial_sequence('citizens',         'citizen_id'),    (SELECT MAX(citizen_id)    FROM citizens));
SELECT setval(pg_get_serial_sequence('service_requests', 'request_id'),    (SELECT MAX(request_id)    FROM service_requests));
SELECT setval(pg_get_serial_sequence('utility_bills',    'bill_id'),       (SELECT MAX(bill_id)       FROM utility_bills));
SELECT setval(pg_get_serial_sequence('sensors',          'sensor_id'),     (SELECT MAX(sensor_id)     FROM sensors));
SELECT setval(pg_get_serial_sequence('sensor_readings',  'reading_id'),    (SELECT MAX(reading_id)    FROM sensor_readings));

-- ---------- PART B: UPDATE / DELETE examples ----------

-- A department finishes handling a request
UPDATE service_requests SET status = 'Resolved' WHERE request_id = 2;

-- A citizen pays an outstanding bill
UPDATE utility_bills SET is_paid = TRUE WHERE bill_id = 4;

-- A sensor goes into maintenance
UPDATE sensors SET status = 'Maintenance' WHERE sensor_id = 6;

-- Give every Public Safety employee a 5% raise
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 5;

-- Remove an old reading from an inactive sensor
DELETE FROM sensor_readings WHERE reading_id = 12;
