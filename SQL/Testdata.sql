-- PostgreSQL Testdata
INSERT INTO customers (lastname, firstname, date_of_birth, address, city, zipcode, mobile, created_at, updated_at)
VALUES ('Meier', 'Hans', '1975-02-15 00:00:00', 'St. Gallerstrasse 20', 'Rorschach', '9400', '079 548 44 26', NOW(), NOW());
INSERT INTO customers (lastname, firstname, date_of_birth, address, city, zipcode, mobile, created_at, updated_at)
VALUES ('Schmid', 'Barbara', '1967-05-17 00:00:00', 'Wilenrain 16', 'Rorschacherberg', '9404', '079 648 55 48', NOW(), NOW());
INSERT INTO customers (lastname, firstname, date_of_birth, address, city, zipcode, mobile, created_at, updated_at)
VALUES ('Fritsche', 'Tanja', '1995-08-05 00:00:00', 'Hauptstrasse 30', 'Staad', '9422', '079 674 82 32', NOW(), NOW());

-- TRUNCATE TABLE therapies;
INSERT INTO therapies (name, name_on_bill, description, duration, price, valid_from, valid_to, created_at, updated_at)
VALUES ('Entspannungs-Massage', 'Rücken-, Nackenmassage', 'Nacken, Schultergürtel, Rücken, Brust', 60, 90, '2026-01-01 00:00:00', NULL, NOW(), NOW());
INSERT INTO therapies (name, name_on_bill, description, duration, price, valid_from, valid_to, created_at, updated_at)
VALUES ('Entspannungs-Massage kurz', 'Rücken-, Nackenmassage', 'Nacken, Schultergürtel', 30, 50, '2026-01-01 00:00:00', NULL, NOW(), NOW());
INSERT INTO therapies (name, name_on_bill, description, duration, price, valid_from, valid_to, created_at, updated_at)
VALUES ('Fussreflexzonenmassage', 'Rücken-, Nackenmassage', 'Füsse, Beine', 30, 50, '2026-01-01 00:00:00', NULL, NOW(), NOW());
INSERT INTO therapies (name, name_on_bill, description, duration, price, valid_from, valid_to, created_at, updated_at)
VALUES ('Tibetische Massage', 'Rücken-, Nackenmassage', 'Ganzkörpermassage Tibetische-Art', 60, 90, '2026-01-01 00:00:00', '2026-12-31 23:59:59', NOW(), NOW());
INSERT INTO therapies (name, name_on_bill, description, duration, price, valid_from, valid_to, created_at, updated_at)
VALUES ('Tibetische Massage', 'Rücken-, Nackenmassage', 'Ganzkörpermassage Tibetische-Art', 60, 100, '2027-01-01 00:00:00', NULL, NOW(), NOW());

-- TRUNCATE TABLE appointments;
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (1, 1, NULL, '2026-11-29 10:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (2, 1, NULL, '2026-11-30 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (3, 2, NULL, '2026-12-01 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (1, 3, NULL, '2026-12-02 10:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (2, 4, NULL, '2026-12-03 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (3, 1, NULL, '2026-12-04 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (1, 2, NULL, '2026-12-05 10:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (2, 3, NULL, '2026-12-06 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (3, 4, NULL, '2026-12-07 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (1, 1, NULL, '2026-12-08 10:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (1, 4, NULL, '2026-12-09 10:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (2, 2, NULL, '2026-12-10 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (3, 3, NULL, '2026-12-11 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (1, 1, NULL, '2026-12-12 10:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (2, 4, NULL, '2026-12-13 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (3, 2, NULL, '2026-12-14 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (1, 3, NULL, '2026-12-15 10:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (2, 1, NULL, '2026-12-16 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (3, 4, NULL, '2026-12-17 14:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (1, 2, NULL, '2026-12-18 10:00:00', NOW(), NOW());
INSERT INTO appointments (customers_id, therapies_id, bill_id, appointment_timestamp, created_at, updated_at)
VALUES (2, 3, NULL, '2026-12-19 14:00:00', NOW(), NOW());

-- TRUNCATE TABLE medical_history_records;
INSERT INTO medical_history_records (customers_id, history_timestamp, history_type, note, markings, markings_image, created_at, updated_at)
VALUES (1, '2026-04-10 10:00:00', 'Medikamente', 'Blutdrucksenkung', NULL, 'body_diagram_gemini1.png', NOW(), NOW());
INSERT INTO medical_history_records (customers_id, history_timestamp, history_type, note, markings, markings_image, created_at, updated_at)
VALUES (2, '2026-04-11 14:00:00', 'Anamnese', 'Verspannungen im Schulterbereich, vor allem links', '[{"points":[{"x":0.6875,"y":0.23476874003189793}],"lineWidth":10},{"points":[{"x":0.7317708333333334,"y":0.23476874003189793}],"lineWidth":10}]', 'body_diagram_gemini1.png', NOW(), NOW());
INSERT INTO medical_history_records (customers_id, history_timestamp, history_type, note, markings, markings_image, created_at, updated_at)
VALUES (3, '2026-04-12 14:00:00', 'Anamnese', 'Knieschmerzen seit 3 Jahren', '[{"points":[{"x":0.22916666666666666,"y":0.7094098883572568}],"lineWidth":15}]', 'body_diagram_gemini1.png', NOW(), NOW());

-- TRUNCATE TABLE bills;
INSERT INTO bills (customers_id, bill_number, filename, data, created_at, updated_at, deleted_at)
VALUES (1, 1, 'quittung.pdf', '{}', NOW(), NOW(), NULL);
INSERT INTO bills (customers_id, bill_number, filename, data, created_at, updated_at, deleted_at)
VALUES (2, 2, 'quittung.pdf', '{}', NOW(), NOW(), NULL);
INSERT INTO bills (customers_id, bill_number, filename, data, created_at, updated_at, deleted_at)
VALUES (3, 3, 'quittung.pdf', '{}', NOW(), NOW(), NULL);
