DROP TABLE IF EXISTS accounts;
CREATE TABLE accounts (
    id BIGINT PRIMARY KEY NOT NULL,
    name VARCHAR(256) NOT NULL,
    description VARCHAR(2048) NULL,
    initial_balance BIGINT NOT NULL,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS categories;
CREATE TABLE categories (
    id BIGINT PRIMARY KEY NOT NULL,
    type INT NOT NULL,
    name VARCHAR(256) NOT NULL,
    description VARCHAR(2048) NULL,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS tags;
CREATE TABLE tags (
    id BIGINT PRIMARY KEY NOT NULL,
    name VARCHAR(256) NOT NULL,
    description VARCHAR(2048) NULL,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS transactions;
CREATE TABLE transactions (
    id BIGINT PRIMARY KEY NOT NULL,
    date DATETIME NOT NULL,
    details VARCHAR(2048) NOT NULL,
    category_id BIGINT NOT NULL,
    total_amount BIGINT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS account_transactions;
CREATE TABLE account_transactions (
    id BIGINT PRIMARY KEY NOT NULL,
    tx_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    amount BIGINT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_account_txns_tx_id ON account_transactions(tx_id);
CREATE INDEX idx_account_txns_account_id ON account_transactions(account_id);

DROP TABLE IF EXISTS transaction_tags;
CREATE TABLE transaction_tags (
    id BIGINT PRIMARY KEY NOT NULL,
    tx_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_txn_tags_tx_id ON transaction_tags(tx_id);
