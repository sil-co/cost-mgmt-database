-- CREATE DATABASE IF NOT EXISTS cost_db;
-- CREATE USER IF NOT EXISTS 'cost-user'@'%' IDENTIFIED BY 'cost-user-pass';
-- GRANT ALL PRIVILEGES ON cost.* TO 'cost-user'@'%';
-- FLUSH PRIVILEGES;

USE cost_db;
CREATE TABLE IF NOT EXISTS user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    password VARCHAR(512) NOT NULL,
    name VARCHAR(255) NOT NULL unique,
    createdAt DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    updatedAt DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS category (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    name VARCHAR(255) NOT NULL,
    color VARCHAR(7),
    budget DECIMAL(12,2) NOT NULL,
    createdAt DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    updatedAt DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
    CONSTRAINT fk_category_user FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE transaction (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    date DATE NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    category_id BIGINT NOT NULL,
    note VARCHAR(255),
    createdAt DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    updatedAt DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
    CONSTRAINT fk_transaction_user FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE,
    CONSTRAINT fk_transaction_category FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- user
-- password: demo123
INSERT INTO user (password, name) VALUES
('$2a$10$77Skt3SLmZNlgVq9IatPc.DSZ3mUFwcySY3dzy003YOVZRdYJHfcK', 'Roger'),
('$2a$10$77Skt3SLmZNlgVq9IatPc.DSZ3mUFwcySY3dzy003YOVZRdYJHfcK', 'Rocks');

-- Categories
INSERT INTO category (user_id, name, color, budget) VALUES
(1, 'Food', '#FF6B6B', 10000),
(1, 'Transport', '#7C7CFF', 20000),
(1, 'Shopping', '#39D98A', 3000),
(1, 'Entertainment', '#FFC861', 200),
(2, 'Investment', '#5FFF61', 1100);

-- Sample transactions
INSERT INTO transaction (user_id, date, amount, category_id, note) VALUES
(1, '2025-09-01', 1200, 1, 'Lunch'),
(1, '2025-09-02', 800, 2, 'Bus fare'),
(1, '2025-09-03', 5000, 3, 'Clothes'),
(1, '2025-09-05', 3000, 4, 'Movie night');
