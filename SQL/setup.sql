-- ==========================================
-- Secure Employee Management REST API - MySQL Setup
-- Creates:
--   1) employee_directory database
--   2) employee table + sample data
--   3) Spring Security JDBC tables: users, authorities
--   4) Sample users/roles (EMPLOYEE/MANAGER/ADMIN)
-- ==========================================

CREATE DATABASE IF NOT EXISTS employee_directory;
USE employee_directory;

-- ---------------------------
-- Employee table
-- ---------------------------
DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
  id INT NOT NULL AUTO_INCREMENT,
  first_name VARCHAR(45) DEFAULT NULL,
  last_name  VARCHAR(45) DEFAULT NULL,
  email      VARCHAR(45) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Sample data (same style as your file)
INSERT INTO employee (id, first_name, last_name, email) VALUES
(1,'Leslie','Andrews','leslie@luv2code.com'),
(2,'Emma','Baumgarten','emma@luv2code.com'),
(3,'Avani','Gupta','avani@luv2code.com'),
(4,'Yuri','Petrov','yuri@luv2code.com'),
(5,'Juan','Vega','juan@luv2code.com');

-- ---------------------------
-- Spring Security JDBC schema
-- ---------------------------
DROP TABLE IF EXISTS authorities;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  username VARCHAR(50) NOT NULL PRIMARY KEY,
  password VARCHAR(500) NOT NULL,
  enabled  BOOLEAN NOT NULL
) ENGINE=InnoDB;

CREATE TABLE authorities (
  username  VARCHAR(50) NOT NULL,
  authority VARCHAR(50) NOT NULL,
  CONSTRAINT fk_authorities_users
    FOREIGN KEY (username) REFERENCES users(username)
) ENGINE=InnoDB;

CREATE UNIQUE INDEX ix_auth_username ON authorities (username, authority);

-- ---------------------------
-- Sample users + roles
-- Password is "test123" (NoOp) => {noop}test123
-- hasRole("EMPLOYEE") expects ROLE_EMPLOYEE etc.
-- ---------------------------
INSERT INTO users (username, password, enabled) VALUES
('santanu', '{noop}test123', true),
('alex',    '{noop}test123', true),
('laptop',  '{noop}test123', true);

INSERT INTO authorities (username, authority) VALUES
('santanu', 'ROLE_EMPLOYEE'),
('alex',    'ROLE_EMPLOYEE'),
('alex',    'ROLE_MANAGER'),
('laptop',  'ROLE_EMPLOYEE'),
('laptop',  'ROLE_MANAGER'),
('laptop',  'ROLE_ADMIN');

SELECT 'Setup completed' AS status;
