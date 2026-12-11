DROP DATABASE IF EXISTS fraud_db;
CREATE DATABASE fraud_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE fraud_db;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE users (
    user_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    risk_level ENUM('DUSUK','ORTA','YUKSEK') NOT NULL DEFAULT 'DUSUK',
    status ENUM('AKTIF','PASIF','BLOKE') NOT NULL DEFAULT 'AKTIF',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE accounts (
    account_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    iban VARCHAR(34) NOT NULL UNIQUE,
    account_type ENUM('VADELI','VADESIZ','ISLETME') NOT NULL DEFAULT 'VADESIZ',
    currency CHAR(3) NOT NULL DEFAULT 'TRY',
    balance DECIMAL(15,2) NOT NULL DEFAULT 0,
    daily_limit DECIMAL(15,2) NOT NULL DEFAULT 10000,
    status ENUM('AKTIF','PASIF','BLOKE') NOT NULL DEFAULT 'AKTIF',
    CONSTRAINT fk_account_user FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT chk_account_balance CHECK (balance >= 0),
    CONSTRAINT chk_account_limit CHECK (daily_limit > 0)
) ENGINE=InnoDB;

CREATE TABLE cards (
    card_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    account_id BIGINT UNSIGNED NOT NULL,
    card_number_masked VARCHAR(19) NOT NULL,
    card_type ENUM('DEBIT','CREDIT','PREPAID') NOT NULL,
    expiration_month TINYINT UNSIGNED NOT NULL,
    expiration_year SMALLINT UNSIGNED NOT NULL,
    status ENUM('AKTIF','PASIF','BLOKE') NOT NULL DEFAULT 'AKTIF',
    CONSTRAINT fk_card_account FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    CONSTRAINT chk_card_month CHECK (expiration_month BETWEEN 1 AND 12)
) ENGINE=InnoDB;

CREATE TABLE merchant_categories (
    category_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE merchants (
    merchant_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_id SMALLINT UNSIGNED NOT NULL,
    merchant_name VARCHAR(120) NOT NULL,
    mcc_code VARCHAR(4),
    is_trusted BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_merchant_category FOREIGN KEY (category_id) REFERENCES merchant_categories(category_id)
) ENGINE=InnoDB;

CREATE TABLE locations (
    location_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(80) NOT NULL,
    district VARCHAR(80) NOT NULL,
    country VARCHAR(80) NOT NULL DEFAULT 'Türkiye',
    risk_score TINYINT UNSIGNED NOT NULL DEFAULT 0,
    CONSTRAINT chk_location_risk CHECK (risk_score BETWEEN 0 AND 100)
) ENGINE=InnoDB;

CREATE TABLE risk_rules (
    rule_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    rule_code VARCHAR(40) NOT NULL UNIQUE,
    rule_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    threshold_amount DECIMAL(15,2),
    threshold_risk_score TINYINT UNSIGNED,
    threshold_count SMALLINT UNSIGNED,
    minutes_window SMALLINT UNSIGNED,
    score_weight TINYINT UNSIGNED NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_rule_score CHECK (score_weight BETWEEN 0 AND 100),
    CONSTRAINT chk_rule_risk_threshold CHECK (
        threshold_risk_score IS NULL OR threshold_risk_score BETWEEN 0 AND 100
    )
) ENGINE=InnoDB;

CREATE TABLE transactions (
    transaction_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    account_id BIGINT UNSIGNED NOT NULL,
    card_id BIGINT UNSIGNED NOT NULL,
    merchant_id BIGINT UNSIGNED NOT NULL,
    location_id BIGINT UNSIGNED NOT NULL,
    transaction_type ENUM('SATIS','PARA_CEKME','TRANSFER','ONLINE','IPTAL') NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'TRY',
    transaction_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('BEKLEMEDE','ONAYLANDI','REDDEDILDI','IPTAL') NOT NULL DEFAULT 'ONAYLANDI',
    description VARCHAR(255),
    risk_score TINYINT UNSIGNED NOT NULL DEFAULT 0,
    CONSTRAINT fk_tx_account FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    CONSTRAINT fk_tx_card FOREIGN KEY (card_id) REFERENCES cards(card_id),
    CONSTRAINT fk_tx_merchant FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id),
    CONSTRAINT fk_tx_location FOREIGN KEY (location_id) REFERENCES locations(location_id),
    CONSTRAINT chk_tx_amount CHECK (amount > 0)
) ENGINE=InnoDB;

CREATE INDEX idx_transactions_account_time ON transactions(account_id, transaction_time);
CREATE INDEX idx_transactions_time ON transactions(transaction_time);

CREATE TABLE fraud_alerts (
    alert_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    transaction_id BIGINT UNSIGNED NOT NULL,
    rule_id SMALLINT UNSIGNED,
    alert_type VARCHAR(40) NOT NULL,
    severity ENUM('DUSUK','ORTA','YUKSEK','KRITIK') NOT NULL,
    risk_score TINYINT UNSIGNED NOT NULL,
    status ENUM('ACIK','INCELENIYOR','ONAYLANDI','KAPALI') NOT NULL DEFAULT 'ACIK',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_by VARCHAR(100),
    resolution_note VARCHAR(255),
    CONSTRAINT fk_alert_transaction FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id),
    CONSTRAINT fk_alert_rule FOREIGN KEY (rule_id) REFERENCES risk_rules(rule_id)
) ENGINE=InnoDB;

CREATE INDEX idx_alerts_status_created ON fraud_alerts(status, created_at);

CREATE TABLE alert_status_history (
    history_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    alert_id BIGINT UNSIGNED NOT NULL,
    old_status VARCHAR(20),
    new_status VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    note VARCHAR(255),
    CONSTRAINT fk_history_alert FOREIGN KEY (alert_id) REFERENCES fraud_alerts(alert_id)
) ENGINE=InnoDB;

CREATE TABLE transaction_audit (
    audit_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    transaction_id BIGINT UNSIGNED,
    operation_type VARCHAR(20) NOT NULL,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    old_risk_score TINYINT UNSIGNED,
    new_risk_score TINYINT UNSIGNED,
    changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE user_devices (
    device_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    device_type ENUM('MOBIL','WEB','ATM','POS') NOT NULL,
    device_name VARCHAR(100) NOT NULL,
    ip_address VARCHAR(45),
    is_trusted BOOLEAN NOT NULL DEFAULT TRUE,
    last_seen_at DATETIME,
    CONSTRAINT fk_device_user FOREIGN KEY (user_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

CREATE TABLE transaction_devices (
    transaction_id BIGINT UNSIGNED NOT NULL,
    device_id BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (transaction_id, device_id),
    CONSTRAINT fk_tx_device_tx FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id),
    CONSTRAINT fk_tx_device_device FOREIGN KEY (device_id) REFERENCES user_devices(device_id)
) ENGINE=InnoDB;
