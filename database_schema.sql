-- FIGGY REGISTRATION FLOW - MYSQL SCHEMA & MOCK DATA
-- Generated for MySQL Workbench

-- 1. Create Schema
CREATE DATABASE IF NOT EXISTS figgy_db;
USE figgy_db;

-- -----------------------------------------------------
-- Table: workers
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS workers (
    worker_id INT AUTO_INCREMENT PRIMARY KEY,
    mobile_number VARCHAR(15) UNIQUE NOT NULL,
    mobile_verified TINYINT(1) DEFAULT 0,
    registration_status ENUM('otp_sent', 'verified', 'profile_complete', 'kyc_done', 'active') DEFAULT 'otp_sent',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- Table: otp_verifications
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS otp_verifications (
    otp_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    otp_code VARCHAR(6) NOT NULL,
    expires_at TIMESTAMP NOT NULL,
    is_used TINYINT(1) DEFAULT 0,
    attempts TINYINT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Table: worker_swiggy_profiles
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS worker_swiggy_profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    swiggy_partner_id VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    platform ENUM('Swiggy', 'Zomato', 'Zepto', 'Porter') DEFAULT 'Swiggy',
    primary_zone VARCHAR(50),
    zone_city VARCHAR(50),
    avg_earnings_per_day DECIMAL(10, 2) DEFAULT 0.00,
    avg_hours_per_day DECIMAL(5, 2) DEFAULT 0.00,
    avg_distance_per_day_km DECIMAL(10, 2) DEFAULT 0.00,
    avg_orders_per_week INT DEFAULT 0,
    active_since DATE,
    webhook_fetched_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Table: worker_weekly_earnings
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS worker_weekly_earnings (
    earning_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    week_start_date DATE NOT NULL,
    total_earnings DECIMAL(10, 2) NOT NULL,
    total_hours DECIMAL(10, 2) NOT NULL,
    total_distance_km DECIMAL(10, 2) NOT NULL,
    total_orders INT NOT NULL,
    day_earnings_json JSON,
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Table: worker_daily_earnings
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS worker_daily_earnings (
    daily_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    earning_date DATE NOT NULL,
    earnings DECIMAL(10, 2) NOT NULL,
    hours_worked DECIMAL(5, 2) NOT NULL,
    distance_km DECIMAL(10, 2) NOT NULL,
    orders_completed INT NOT NULL,
    zone VARCHAR(50),
    is_disruption_day TINYINT(1) DEFAULT 0,
    data_source ENUM('swiggy_webhook', 'manual', 'gps_derived') DEFAULT 'swiggy_webhook',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY (worker_id, earning_date),
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Table: worker_daily_warnings
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS worker_daily_warnings (
    warning_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    warning_date DATE NOT NULL,
    warning_type ENUM('low_earnings', 'low_hours', 'disruption_impact', 'premium_risk', 'zone_risk'),
    severity ENUM('info', 'warning', 'critical'),
    today_earnings DECIMAL(10, 2),
    rolling_avg_earnings DECIMAL(10, 2),
    drop_percentage DECIMAL(5, 2),
    message VARCHAR(255),
    is_resolved TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Table: worker_aadhaar_kyc
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS worker_aadhaar_kyc (
    aadhaar_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    aadhaar_last4 CHAR(4) NOT NULL,
    aadhaar_hash VARCHAR(128) NOT NULL, -- SHA-256
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('M', 'F', 'O') NOT NULL,
    state VARCHAR(50),
    verification_source ENUM('digilocker', 'okyc', 'manual') DEFAULT 'digilocker',
    verified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Table: kyc_documents
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS kyc_documents (
    doc_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    doc_type ENUM('aadhaar_front', 'aadhaar_back', 'pan', 'bank_passbook', 'cancelled_cheque'),
    original_filename VARCHAR(255),
    file_size_kb INT,
    mime_type ENUM('image/jpeg', 'image/png', 'application/pdf'),
    s3_bucket VARCHAR(80),
    s3_key VARCHAR(300),
    thumbnail_key VARCHAR(300),
    checksum_sha256 CHAR(64),
    upload_status ENUM('pending', 'uploaded', 'verified', 'rejected') DEFAULT 'pending',
    rejection_reason VARCHAR(255),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    verified_at TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Table: doc_image_metadata
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS doc_image_metadata (
    meta_id INT AUTO_INCREMENT PRIMARY KEY,
    doc_id INT NOT NULL,
    image_width_px INT,
    image_height_px INT,
    ocr_text_extracted TEXT,
    ocr_confidence DECIMAL(5, 2),
    is_blurry TINYINT(1),
    blur_score DECIMAL(5, 3),
    version TINYINT DEFAULT 1,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY (doc_id, version),
    FOREIGN KEY (doc_id) REFERENCES kyc_documents(doc_id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Table: insurance_policies
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS insurance_policies (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    policy_number VARCHAR(20) UNIQUE NOT NULL,
    income_category ENUM('low', 'medium', 'high'),
    weekly_premium DECIMAL(10, 2),
    max_payout_per_week DECIMAL(10, 2),
    coverage_triggers JSON,
    policy_status ENUM('pending', 'active', 'suspended', 'expired') DEFAULT 'pending',
    activated_at TIMESTAMP,
    expires_at DATE,
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE
);


-- =====================================================
-- MOCK DATA INSERTION
-- =====================================================

-- 1. Workers
INSERT INTO workers (worker_id, mobile_number, mobile_verified, registration_status) VALUES
(1001, '+919876543210', 1, 'active'),
(1002, '+919876543211', 1, 'active'),
(1003, '+919876543212', 1, 'kyc_done'),
(1004, '+919876543213', 1, 'profile_complete');

-- 2. Swiggy Profiles
INSERT INTO worker_swiggy_profiles (worker_id, swiggy_partner_id, full_name, primary_zone, zone_city, avg_earnings_per_day, avg_hours_per_day, active_since) VALUES
(1001, 'SW-55821', 'Ravi Kumar', 'Adyar', 'Chennai', 850.50, 8.5, '2023-01-15'),
(1002, 'SW-99201', 'Mani Selvam', 'Whitefield', 'Bangalore', 920.00, 9.0, '2022-11-10'),
(1003, 'SW-44123', 'Priya Lakshmi', 'Anna Nagar', 'Chennai', 780.00, 7.5, '2023-05-20'),
(1004, 'SW-22987', 'Karthik Raj', 'Gachibowli', 'Hyderabad', 0.00, 0.0, '2024-02-01');

-- 3. Daily Earnings for Ravi (1001) - 14 Days
INSERT INTO worker_daily_earnings (worker_id, earning_date, earnings, hours_worked, distance_km, orders_completed, zone, is_disruption_day) VALUES
(1001, '2026-04-28', 840.00, 8.0, 45.2, 12, 'Adyar', 0),
(1001, '2026-04-29', 860.00, 8.5, 48.0, 14, 'Adyar', 0),
(1001, '2026-04-30', 820.00, 8.0, 42.5, 11, 'Adyar', 0),
(1001, '2026-05-01', 890.00, 9.0, 52.1, 15, 'Adyar', 0),
(1001, '2026-05-02', 910.00, 9.0, 55.0, 16, 'Adyar', 0),
(1001, '2026-05-03', 850.00, 8.5, 47.0, 13, 'Adyar', 0),
(1001, '2026-05-04', 180.00, 2.0, 10.0, 3, 'Adyar', 1), -- CITY STRIKE
(1001, '2026-05-05', 870.00, 8.5, 50.0, 14, 'Adyar', 0),
(1001, '2026-05-06', 845.00, 8.0, 46.5, 12, 'Adyar', 0),
(1001, '2026-05-07', 830.00, 8.0, 44.0, 11, 'Adyar', 0),
(1001, '2026-05-08', 880.00, 9.0, 51.0, 15, 'Adyar', 0),
(1001, '2026-05-09', 210.00, 3.0, 15.0, 4, 'Adyar', 1), -- HEAVY RAIN
(1001, '2026-05-10', 860.00, 8.5, 49.0, 14, 'Adyar', 0),
(1001, '2026-05-11', 855.00, 8.5, 48.5, 13, 'Adyar', 0);

-- 4. Aadhaar KYC
INSERT INTO worker_aadhaar_kyc (worker_id, aadhaar_last4, aadhaar_hash, full_name, dob, gender, state) VALUES
(1001, '4821', 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', 'Ravi Kumar', '1995-03-12', 'M', 'Tamil Nadu'),
(1003, '9901', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'Priya Lakshmi', '1998-07-22', 'F', 'Tamil Nadu');

-- 5. KYC Documents & Metadata for Priya (Rejected PAN)
INSERT INTO kyc_documents (doc_id, worker_id, doc_type, s3_key, upload_status, rejection_reason) VALUES
(5001, 1003, 'pan', 'workers/1003/pan/pan_card_v1.jpg', 'rejected', 'Image is too blurry for OCR extraction');

INSERT INTO doc_image_metadata (doc_id, blur_score, ocr_confidence, ocr_text_extracted) VALUES
(5001, 0.041, 34.00, 'P..Y. L.KS.MI ... PAN: ABCPXXXXX');

-- 6. Insurance Policies
INSERT INTO insurance_policies (worker_id, policy_number, income_category, weekly_premium, max_payout_per_week, coverage_triggers, policy_status, activated_at) VALUES
(1001, 'FGY-2026-55821', 'medium', 68.00, 1200.00, '{"rain": 1, "heat": 1, "aqi": 1}', 'active', '2026-05-11 10:00:00'),
(1002, 'FGY-2026-99201', 'high', 99.00, 1500.00, '{"rain": 1, "heat": 1, "aqi": 1, "strike": 1}', 'active', '2026-05-10 09:30:00');

-- 7. Automated Warning for Ravi's Disruption Day (May 9)
INSERT INTO worker_daily_warnings (worker_id, warning_date, warning_type, severity, today_earnings, rolling_avg_earnings, drop_percentage, message) VALUES
(1001, '2026-05-09', 'disruption_impact', 'warning', 210.00, 858.00, 75.52, 'Severe earnings drop detected due to weather disruption.');
