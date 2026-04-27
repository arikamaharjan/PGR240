package com.example.service;

import com.example.model.UserLogin;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class LoginService {

    private static final Logger logger = LoggerFactory.getLogger(LoginService.class);

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    public void initTable(JdbcTemplate jdbcTemplate) {
        jdbcTemplate.execute(
            "CREATE TABLE IF NOT EXISTS login_users (" +
            "id BIGINT AUTO_INCREMENT PRIMARY KEY," +
            "name VARCHAR(255) NOT NULL UNIQUE," +
            "password VARCHAR(255) NOT NULL" +
            ")"
        );
        logger.info("login_users table initialized");
    }

    public UserLogin register(String name, String password) {
        List<String> existing = jdbcTemplate.queryForList(
            "SELECT name FROM login_users WHERE name = ?", String.class, name);
        if (!existing.isEmpty()) {
            logger.warn("Signup attempted with existing name: {}", name);
            throw new RuntimeException("User already exists: " + name);
        }
        jdbcTemplate.update(
            "INSERT INTO login_users (name, password) VALUES (?, ?)", name, password);
        logger.info("User registered in DB: {}", name);
        return new UserLogin(name, password);
    }

    public boolean login(String name, String password) {
        List<String> passwords = jdbcTemplate.queryForList(
            "SELECT password FROM login_users WHERE name = ?", String.class, name);
        if (passwords.isEmpty()) {
            logger.warn("Login attempted for unknown user: {}", name);
            return false;
        }
        boolean valid = passwords.get(0).equals(password);
        if (valid) {
            logger.info("User logged in: {}", name);
        } else {
            logger.warn("Invalid password for user: {}", name);
        }
        return valid;
    }

    public void logout(String name) {
        logger.info("User logged out: {}", name);
    }

    public boolean isLoggedIn(String name) {
        return true;
    }
}