CREATE DATABASE SocialNetworkDB;
USE SocialNetworkDB;

DELIMITER //

CREATE TRIGGER trg_before_insert_users
BEFORE INSERT ON users
FOR EACH ROW
BEGIN
    IF NEW.email NOT LIKE '%@%.%' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid email format';
    END IF;

    IF NEW.username NOT REGEXP '^[A-Za-z0-9_]+$' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid username format';
    END IF;
END;
//

CREATE PROCEDURE add_user(
    IN p_username VARCHAR(50),
    IN p_email VARCHAR(100),
    IN p_created_at DATE
)
BEGIN
    INSERT INTO users (username, email, created_at)
    VALUES (p_username, p_email, p_created_at);
END;
//

DELIMITER ;

CALL add_user('valid_user_1', 'valid1@example.com', '2025-01-20');

CALL add_user('invalid-user', 'invalid@example.com', '2025-01-21');

CALL add_user('valid_user_2', 'invalidemail', '2025-01-22');

SELECT * FROM users;
