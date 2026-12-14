/*CLIENT*/
INSERT INTO client (
    id_client, first_name, last_name,
    phone_number, year_of_birth,
    national_card_number, email,
    password, status
)
VALUES
(1, 'John', 'Smith', 261340001, '1995-01-01', 100001, 'john@gmail.com', 'hash_001', TRUE),
(2, 'Sarah', 'Johnson', 261340002, '1990-01-01', 100002, 'sarah@gmail.com', 'hash_002', TRUE),
(3, 'Michael', 'Brown', 261340003, '2000-01-01', 100003, 'michael@gmail.com', 'hash_003', TRUE),
(4, 'Emma', 'Wilson', 261340004, '1985-01-01', 100004, 'emma@gmail.com', 'hash_004', FALSE),
(5, 'David', 'Taylor', 261340005, '1998-01-01', 100005, 'david@gmail.com', 'hash_005', TRUE);

/*DRIVER*/
INSERT INTO driver (
    id_driver, first_name, last_name,
    phone_number, liscence_number,
    year_liscence_obtention, year_experience,
    email, password, status
)
VALUES
(1, 'James', 'Miller', 261350001, 200001, '2015-01-01', 10, 'james@company.com', 'hash_101', TRUE),
(2, 'Robert', 'Davis', 261350002, 200002, '2018-01-01', 7, 'robert@company.com', 'hash_102', TRUE),
(3, 'Linda', 'Garcia', 261350003, 200003, '2012-01-01', 13, 'linda@company.com', 'hash_103', TRUE),
(4, 'William', 'Martinez', 261350004, 200004, '2020-01-01', 5, 'william@company.com', 'hash_104', FALSE),
(5, 'Olivia', 'Anderson', 261350005, 200005, '2019-01-01', 6, 'olivia@company.com', 'hash_105', TRUE);

/*CAR*/
INSERT INTO car (
    id_car, immatriculation_number,
    car_model, car_brand, car_sits_number,
    car_color, year_of_first_usage,
    year_bought, state
)
VALUES
(1, 'TAA-1234', 'Corolla', 'Toyota', 5, 'White', '2020-01-01', '2022-01-01', 'OLD'),
(2, 'TBB-5678', 'Civic', 'Honda', 5, 'Black', '2022-01-01', '2023-01-01', 'OLD'),
(3, 'TCC-9012', 'Duster', 'Dacia', 5, 'Red', '2021-01-01', '2021-01-01', 'OLD'),
(4, 'TDD-3456', 'Model 3', 'Tesla', 5, 'Blue', '2024-01-01', '2024-01-01', 'NEW'),
(5, 'TEE-7890', 'Hilux', 'Toyota', 5, 'Grey', '2019-01-01', '2020-01-01', 'OLD'),
(6, 'TFF-1122', 'Sportage', 'Kia', 5, 'Silver', '2025-01-01', '2025-01-01', 'NEW');

/*RENTAL*/

INSERT INTO rental (
    id_rental, date_of_begining, date_of_end,
    status, car_kilometer_number_begining,
    car_kilometer_number_end,
    id_client, id_car, id_driver
)
VALUES
(1, '2026-01-05', '2026-01-08', 'DONE', 15000, 15300, 1, 1, 1),

(2, '2026-01-10', '2026-01-12', 'DONE', 22000, 22450, 2, 2, 2),

(3, '2026-02-01', '2026-02-05', 'DONE', 10000, 10500, 1, 3, NULL),

(4, '2026-02-10', '2026-02-15', 'CANCELLED', 30000, NULL, 3, 5, NULL),

(5, '2026-03-01', '2026-03-05', 'IN_PROGRESS', 5000, NULL, 2, 4, 3),

(6, '2026-03-10', '2026-03-12', 'NOT_BEGAN', 0, NULL, 3, 2, 1),

(7, '2026-04-01', '2026-04-03', 'DONE', 18000, 18200, 1, 5, 2),

(8, '2026-04-10', '2026-04-12', 'DONE', 8000, 8250, 2, 1, 3);