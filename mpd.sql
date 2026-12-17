CREATE TABLE client (
    id_client INT PRIMARY KEY , 
    first_name VARCHAR(100) , 
    last_name VARCHAR(100) NOT NULL , 
    phone_number INT NOT NULL UNIQUE , 
    year_of_birth DATE NOT NULL , 
    national_card_number INT NOT NULL, 
    email VARCHAR(200) NOT NULL UNIQUE ,
    password TEXT NOT NULL , 
    status BOOLEAN NOT NULL ,

    CHECK(email LIKE '%@%')
);

CREATE TABLE driver (
    id_driver INT PRIMARY KEY , 
    first_name VARCHAR(100) , 
    last_name VARCHAR(100) NOT NULL , 
    phone_number INT NOT NULL UNIQUE , 
    liscence_number INT NOT NULL UNIQUE ,
    year_liscence_obtention DATE NOT NULL , 
    year_experience INT NOT NULL ,
    email VARCHAR(200) NOT NULL UNIQUE ,
    password TEXT NOT NULL , 
    status BOOLEAN NOT NULL ,

    CHECK(email LIKE '%@%')
);

CREATE TYPE state AS ENUM('OLD','NEW');

CREATE TABLE car (
    id_car INT PRIMARY KEY ,
    immatriculation_number VARCHAR(200) NOT NULL, 
    car_model VARCHAR(200) NOT NULL , 
    car_brand VARCHAR(200) NOT NULL , 
    car_sits_number INT NOT NULL , 
    car_color VARCHAR(100) NOT NULL , 
    car_description VARCHAR(100) NOT NULL, 
    year_of_first_usage DATE NOT NULL , 
    year_bought DATE NOT NULL , 
    state state NOT NULL ,

    check(car_sits_number > 0)
);

CREATE TYPE rental_status AS ENUM('DONE','CANCELLED','IN_PROGRESS','NOT_BEGAN');

CREATE TABLE rental (
    id_rental INT PRIMARY KEY , 
    date_of_begining DATE NOT NULL ,
    date_of_end DATE NOT NULL ,
    status rental_status NOT NULL , 
    car_kilometer_number_begining INT NOT NULL ,
    car_kilometer_number_end INT ,
    id_client INT NOT NULL , 
    id_car INT NOT NULL , 
    id_driver INT , 

    CONSTRAINT fk_id_client FOREIGN KEY (id_client) REFERENCES client(id_client),
    CONSTRAINT fk_id_car FOREIGN KEY (id_car) REFERENCES car(id_car),
    CONSTRAINT fk_id_driver FOREIGN KEY (id_driver) REFERENCES driver(id_driver)
);
