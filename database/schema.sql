-- Transaction Monitor Database Schema
-- SQLite Database Schema for Credit Card Transaction Monitoring System
-- Author: IBM Bob Workshop

PRAGMA foreign_keys = ON;

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS transaction_alerts;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS merchants;
DROP TABLE IF EXISTS cards;

-- Cards Table
-- 信用卡資料表
CREATE TABLE cards (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    card_number VARCHAR(16) NOT NULL UNIQUE,
    cardholder_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL,
    credit_limit DECIMAL(12,2) NOT NULL DEFAULT 0,
    issue_date DATE,
    expiry_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Create index on card_number for faster lookups
CREATE INDEX idx_cards_number ON cards(card_number);
CREATE INDEX idx_cards_status ON cards(status);

-- Merchants Table
-- 商店資料表
CREATE TABLE merchants (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(200) NOT NULL,
    category VARCHAR(50) NOT NULL,
    location VARCHAR(200),
    risk_level VARCHAR(20) NOT NULL DEFAULT 'LOW',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Create index on category for filtering
CREATE INDEX idx_merchants_category ON merchants(category);

-- Transactions Table
-- 交易資料表
CREATE TABLE transactions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    card_id INTEGER NOT NULL,
    merchant_id INTEGER NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    transaction_time TIMESTAMP NOT NULL,
    description VARCHAR(500),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (card_id) REFERENCES cards(id),
    FOREIGN KEY (merchant_id) REFERENCES merchants(id)
);

-- Create indexes for common queries
CREATE INDEX idx_transactions_card ON transactions(card_id);
CREATE INDEX idx_transactions_merchant ON transactions(merchant_id);
CREATE INDEX idx_transactions_time ON transactions(transaction_time);
CREATE INDEX idx_transactions_amount ON transactions(amount);
CREATE INDEX idx_transactions_status ON transactions(status);

-- Transaction Alerts Table
-- 交易警示資料表
CREATE TABLE transaction_alerts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    transaction_id INTEGER NOT NULL,
    alert_type VARCHAR(50) NOT NULL,
    severity VARCHAR(20) NOT NULL,
    message VARCHAR(500) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'NEW',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP,
    FOREIGN KEY (transaction_id) REFERENCES transactions(id)
);

-- Create indexes for alert queries
CREATE INDEX idx_alerts_transaction ON transaction_alerts(transaction_id);
CREATE INDEX idx_alerts_type ON transaction_alerts(alert_type);
CREATE INDEX idx_alerts_status ON transaction_alerts(status);
CREATE INDEX idx_alerts_created ON transaction_alerts(created_at);

-- cards: 信用卡資料表 - 儲存信用卡基本資訊
-- merchants: 商店資料表 - 儲存特約商店資訊
-- transactions: 交易資料表 - 儲存所有信用卡交易記錄
-- transaction_alerts: 交易警示資料表 - 儲存異常交易警示
