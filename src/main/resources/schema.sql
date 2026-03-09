-- ============================================================
--  Flight Reservation System — Database Schema
--  Run this once to create / reset the database structure.
-- ============================================================

CREATE DATABASE IF NOT EXISTS flight_reservation;
USE flight_reservation;

-- ── user ─────────────────────────────────────────────────────
DROP TABLE IF EXISTS ticket;
DROP TABLE IF EXISTS booking;
DROP TABLE IF EXISTS flight;
DROP TABLE IF EXISTS user;

CREATE TABLE user (
    user_id   BIGINT       NOT NULL AUTO_INCREMENT,
    email     VARCHAR(100) NOT NULL UNIQUE,
    password  VARCHAR(255) NOT NULL,
    role      VARCHAR(50)  NOT NULL DEFAULT 'USER',
    PRIMARY KEY (user_id)
);

-- ── flight ────────────────────────────────────────────────────
CREATE TABLE flight (
    flight_id      BIGINT       NOT NULL AUTO_INCREMENT,
    flight_number  VARCHAR(50)  NOT NULL UNIQUE,
    source         VARCHAR(50)  NOT NULL,
    destination    VARCHAR(50)  NOT NULL,
    departure_time VARCHAR(50)  NOT NULL,
    arrival_time   VARCHAR(50)  NOT NULL,
    capacity       INT          NOT NULL DEFAULT 20,
    price_per_seat DOUBLE       NOT NULL,
    PRIMARY KEY (flight_id)
);

-- ── booking ───────────────────────────────────────────────────
CREATE TABLE booking (
    booking_id   BIGINT       NOT NULL AUTO_INCREMENT,
    booking_date DATE         NOT NULL,
    journey_date DATE         NOT NULL,
    seats        INT          NOT NULL,
    total_price  DOUBLE       NOT NULL,
    status       VARCHAR(50)  NOT NULL DEFAULT 'CONFIRMED',
    flight_id    BIGINT       NOT NULL,
    user_id      BIGINT       NOT NULL,
    PRIMARY KEY (booking_id),
    CONSTRAINT fk_booking_flight FOREIGN KEY (flight_id) REFERENCES flight (flight_id),
    CONSTRAINT fk_booking_user   FOREIGN KEY (user_id)   REFERENCES user   (user_id)
);

-- ── ticket ────────────────────────────────────────────────────
CREATE TABLE ticket (
    pnr_no         BIGINT       NOT NULL AUTO_INCREMENT,
    passenger_name VARCHAR(50)  NOT NULL,
    gender         VARCHAR(50)  NOT NULL,
    age            INT          NOT NULL,
    journey_date   DATE         NOT NULL,
    seat_no        VARCHAR(20)  NOT NULL,
    booking_id     BIGINT       NOT NULL,
    status         VARCHAR(50)  NOT NULL DEFAULT 'ACTIVE',
    PRIMARY KEY (pnr_no),
    CONSTRAINT fk_ticket_booking FOREIGN KEY (booking_id) REFERENCES booking (booking_id)
);
