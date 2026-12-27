CREATE DATABASE IF NOT EXISTS lpg_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE lpg_db;

CREATE TABLE IF NOT EXISTS users (
  mobile VARCHAR(10) NOT NULL,
  fullname VARCHAR(100) NOT NULL,
  state VARCHAR(50) NOT NULL,
  password VARCHAR(255) NOT NULL,
  PRIMARY KEY (mobile)
);

CREATE TABLE IF NOT EXISTS bookings (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  mobile VARCHAR(10) NOT NULL,
  cylinder_type VARCHAR(50) NOT NULL,
  address VARCHAR(500) NOT NULL,
  payment_mode VARCHAR(50) NOT NULL,
  booking_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_bookings_mobile (mobile),
  CONSTRAINT fk_bookings_user
    FOREIGN KEY (mobile) REFERENCES users (mobile)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);
