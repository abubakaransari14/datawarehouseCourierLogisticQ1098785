-- Creating the Database
DROP DATABASE IF EXISTS abubakarXDB;
CREATE DATABASE abubakarXDB;

-- roles
CREATE TABLE abubakarXDB.roles (
    role_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE
);

-- depart
CREATE TABLE abubakarXDB.departments (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- countries
CREATE TABLE abubakarXDB.countries (
    country_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(2) NOT NULL UNIQUE,
    country_name VARCHAR(100) NOT NULL
);

-- cities
CREATE TABLE abubakarXDB.cities (
    city_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    city_code VARCHAR(10) NOT NULL,
    city_name VARCHAR(100) NOT NULL,
    country_id INT UNSIGNED NOT NULL,
    UNIQUE (country_id, city_code),
    FOREIGN KEY (country_id) REFERENCES abubakarXDB.countries(country_id)
);
-- parcel type
CREATE TABLE abubakarXDB.parcel_types (
    parcel_type_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL UNIQUE
);

-- statuses
CREATE TABLE abubakarXDB.statuses (
    status_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    status_key CHAR(3) NOT NULL UNIQUE,
    display_name VARCHAR(100) NOT NULL
);

-- 2. Users Table
CREATE TABLE abubakarXDB.users (
    user_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    role_id INT UNSIGNED NOT NULL,
    department_id INT UNSIGNED NULL,
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    email VARCHAR(150) UNIQUE,
    password_hash VARCHAR(255),
    phone VARCHAR(30),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES abubakarXDB.roles(role_id),
    FOREIGN KEY (department_id) REFERENCES abubakarXDB.departments(department_id)
);

-- 3. Customers Table
CREATE TABLE abubakarXDB.customers (
    customer_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    company_name VARCHAR(200),
    contact_name VARCHAR(150),
    contact_phone VARCHAR(30),
    contact_email VARCHAR(150),
    billing_address VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES abubakarXDB.users(user_id)
);

-- 4. Bookings Table
CREATE TABLE abubakarXDB.bookings (
    booking_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    cn_no VARCHAR(50) NOT NULL UNIQUE,
    customer_id INT UNSIGNED NOT NULL,
    booked_by INT UNSIGNED NOT NULL, 
    parcel_type_id INT UNSIGNED NOT NULL,
    weight_kg DECIMAL(9,3),
    price DECIMAL(12,2),
    origin_city_id INT UNSIGNED NOT NULL,
    dest_city_id INT UNSIGNED NOT NULL,
    current_status_id INT UNSIGNED NOT NULL,
    comments VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES abubakarXDB.customers(customer_id),
    FOREIGN KEY (booked_by) REFERENCES abubakarXDB.users(user_id),
    FOREIGN KEY (parcel_type_id) REFERENCES abubakarXDB.parcel_types(parcel_type_id),
    FOREIGN KEY (origin_city_id) REFERENCES abubakarXDB.cities(city_id),
    FOREIGN KEY (dest_city_id) REFERENCES abubakarXDB.cities(city_id),
    FOREIGN KEY (current_status_id) REFERENCES abubakarXDB.statuses(status_id)
);

-- 5. Bookings Backup Table
CREATE TABLE abubakarXDB.bookings_backup (
    backup_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    booking_id INT UNSIGNED NOT NULL,
    cn_no VARCHAR(50) NOT NULL,
    customer_id INT UNSIGNED NOT NULL,
    booked_by INT UNSIGNED NOT NULL,
    parcel_type_id INT UNSIGNED NOT NULL,
    weight_kg DECIMAL(9,3),
    price DECIMAL(12,2),
    origin_city_id INT UNSIGNED NOT NULL,
    dest_city_id INT UNSIGNED NOT NULL,
    current_status_id INT UNSIGNED NOT NULL,
    comments VARCHAR(500),
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    backup_status CHAR(3) DEFAULT 'DEL',
    backup_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES abubakarXDB.customers(customer_id),
    FOREIGN KEY (booked_by) REFERENCES abubakarXDB.users(user_id),
    FOREIGN KEY (parcel_type_id) REFERENCES abubakarXDB.parcel_types(parcel_type_id),
    FOREIGN KEY (origin_city_id) REFERENCES abubakarXDB.cities(city_id),
    FOREIGN KEY (dest_city_id) REFERENCES abubakarXDB.cities(city_id),
    FOREIGN KEY (current_status_id) REFERENCES abubakarXDB.statuses(status_id)
);

-- 6. Pickups Table
CREATE TABLE abubakarXDB.pickups (
    pickup_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    booking_id INT UNSIGNED NOT NULL,
    rider_id INT UNSIGNED NULL,
    picked_by_staff INT UNSIGNED NULL,
    pickup_status_id INT UNSIGNED NOT NULL,
    pickup_type VARCHAR(50), -- by the rider or by self
    comments VARCHAR(500),
    pickup_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES abubakarXDB.bookings(booking_id),
    FOREIGN KEY (rider_id) REFERENCES abubakarXDB.users(user_id),
    FOREIGN KEY (picked_by_staff) REFERENCES abubakarXDB.users(user_id),
    FOREIGN KEY (pickup_status_id) REFERENCES abubakarXDB.statuses(status_id)
);

-- 7. Rider Assignments
CREATE TABLE abubakarXDB.rider_assignments (
    assignment_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    booking_id INT UNSIGNED NOT NULL,
    rider_id INT UNSIGNED NOT NULL,
    assigned_by INT UNSIGNED NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status_id INT UNSIGNED NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES abubakarXDB.bookings(booking_id),
    FOREIGN KEY (rider_id) REFERENCES abubakarXDB.users(user_id),
    FOREIGN KEY (assigned_by) REFERENCES abubakarXDB.users(user_id),
    FOREIGN KEY (status_id) REFERENCES abubakarXDB.statuses(status_id)
);

-- 8. Manifests
CREATE TABLE abubakarXDB.manifests (
    manifest_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    booking_id INT UNSIGNED NOT NULL,
    created_by INT UNSIGNED NOT NULL,
    manifest_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    comments VARCHAR(500),
    FOREIGN KEY (booking_id) REFERENCES abubakarXDB.bookings(booking_id),
    FOREIGN KEY (created_by) REFERENCES abubakarXDB.users(user_id)
);

-- 9. De-Manifests
CREATE TABLE abubakarXDB.demanifests (
    demanifest_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    booking_id INT UNSIGNED NOT NULL,
    created_by INT UNSIGNED NOT NULL,
    demanifest_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reason VARCHAR(255),
    FOREIGN KEY (booking_id) REFERENCES abubakarXDB.bookings(booking_id),
    FOREIGN KEY (created_by) REFERENCES abubakarXDB.users(user_id)
);

-- 10. Arrivals
CREATE TABLE abubakarXDB.arrivals (
    arrival_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    booking_id INT UNSIGNED NOT NULL,
    received_by INT UNSIGNED NOT NULL,
    arrival_city_id INT UNSIGNED NOT NULL,
    arrival_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    comments VARCHAR(500),
    FOREIGN KEY (booking_id) REFERENCES abubakarXDB.bookings(booking_id),
    FOREIGN KEY (received_by) REFERENCES abubakarXDB.users(user_id),
    FOREIGN KEY (arrival_city_id) REFERENCES abubakarXDB.cities(city_id)
);

-- 11. De-Arrivals
CREATE TABLE abubakarXDB.dearrivals (
    dearrival_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    booking_id INT UNSIGNED NOT NULL,
    handled_by INT UNSIGNED NOT NULL,
    dearrival_city_id INT UNSIGNED NOT NULL,
    dearrival_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reason VARCHAR(255),
    FOREIGN KEY (booking_id) REFERENCES abubakarXDB.bookings(booking_id),
    FOREIGN KEY (handled_by) REFERENCES abubakarXDB.users(user_id),
    FOREIGN KEY (dearrival_city_id) REFERENCES abubakarXDB.cities(city_id)
);

