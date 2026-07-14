-- ═══════════════════════════════════════════════════════════════
--  KLA WasteNet MVP — MySQL Database Setup
--  Run as MySQL root: mysql -u root -p < mysql_setup.sql
-- ═══════════════════════════════════════════════════════════════

-- Create database
CREATE DATABASE IF NOT EXISTS kla_wastenet_mvp
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- Create user (change password in production!)
CREATE USER IF NOT EXISTS 'kla_user'@'localhost' IDENTIFIED BY 'KlaWaste2024!';

-- Grant permissions
GRANT ALL PRIVILEGES ON kla_wastenet_mvp.* TO 'kla_user'@'localhost';
FLUSH PRIVILEGES;

-- Verify
SELECT User, Host FROM mysql.user WHERE User = 'kla_user';
SHOW DATABASES LIKE 'kla_wastenet_mvp';

SELECT '✅ MySQL database and user created successfully!' AS status;
