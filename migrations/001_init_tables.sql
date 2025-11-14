-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Users table
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    wallet_address VARCHAR(42) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Trading sessions table
CREATE TABLE trading_sessions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    entry_price DECIMAL(20, 8) NOT NULL,
    stop_loss DECIMAL(20, 8) NOT NULL,
    take_profit DECIMAL(20, 8) NOT NULL,
    position_size DECIMAL(20, 8) NOT NULL,
    leverage INTEGER DEFAULT 1,
    currency_pair VARCHAR(20) NOT NULL,
    calculated_profit DECIMAL(20, 8),
    calculated_loss DECIMAL(20, 8),
    risk_reward_ratio DECIMAL(10, 4),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Price feeds table
CREATE TABLE price_feeds (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    currency_pair VARCHAR(20) NOT NULL,
    price DECIMAL(20, 8) NOT NULL,
    source VARCHAR(50) NOT NULL,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Indexes for performance
CREATE INDEX idx_users_wallet_address ON users(wallet_address);
CREATE INDEX idx_trading_sessions_user_id ON trading_sessions(user_id);
CREATE INDEX idx_trading_sessions_created_at ON trading_sessions(created_at);
CREATE INDEX idx_price_feeds_currency_pair ON price_feeds(currency_pair);
CREATE INDEX idx_price_feeds_timestamp ON price_feeds(timestamp);