DROP DATABASE IF EXISTS dmv;
DROP TABLE IF EXISTS persons CASCADE;
DROP TABLE IF EXISTS licenses;

CREATE DATABASE dmv;
\c dmv;

CREATE TABLE persons (
  id serial PRIMARY KEY,
  first_name text NOT NULL,
  last_name text NOT NULL
);

CREATE TABLE licenses (
  id serial PRIMARY KEY,
  address text NOT NULL,
  eye_color text NOT NULL,
  date_of_birth date NOT NULL,
  person_id INTEGER NOT NULL UNIQUE,
    CONSTRAINT fk_licenses_person
    FOREIGN KEY (person_id)
    REFERENCES persons(id)
    ON DELETE CASCADE
);

-- CREATE TABLE licenses (
--   id SERIAL PRIMARY KEY,
--   address TEXT NOT NULL,
--   eye_color TEXT NOT NULL,
--   date_of_birth DATE NOT NULL,
--   person_id integer UNIQUE NOT NULL REFERENCES persons(id) ON DELETE CASCADE
-- );
