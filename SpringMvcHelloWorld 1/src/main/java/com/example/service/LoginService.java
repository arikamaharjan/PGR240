// package com.example.service;

// import com.example.model.UserLogin;
// import org.slf4j.Logger;
// import org.slf4j.LoggerFactory;
// import org.springframework.stereotype.Service;

// import java.util.HashMap;
// import java.util.Map;

// @Service
// public class LoginService {

//     private static final Logger logger = LoggerFactory.getLogger(LoginService.class);

//     // Simple in-memory store — replace with DB later
//     private final Map<String, String> userStore = new HashMap<>();

//     public UserLogin register(String name, String password) {
//         if (userStore.containsKey(name)) {
//             logger.warn("Signup attempted with existing name: {}", name);
//             throw new RuntimeException("User already exists: " + name);
//         }

//         userStore.put(name, password);
//         logger.info("User registered: name={}", name);
//         return new UserLogin(name, password);
//     }

//     public boolean login(String name, String password) {
//         if (!userStore.containsKey(name)) {
//             logger.warn("Login attempted for unknown user: {}", name);
//             return false;
//         }

//         boolean valid = userStore.get(name).equals(password);
//         if (!valid) {
//             logger.warn("Invalid password for user: {}", name);
//         }
//         return valid;
//     }
// }
package com.example.service;

import com.example.model.UserLogin;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class LoginService {

    private static final Logger logger = LoggerFactory.getLogger(LoginService.class);

    private final Map<String, String> userStore = new HashMap<>();
    private final Map<String, Boolean> loginState = new HashMap<>(); // tracks who is logged in

    public UserLogin register(String name, String password) {
        if (userStore.containsKey(name)) {
            logger.warn("Signup attempted with existing name: {}", name);
            throw new RuntimeException("User already exists: " + name);
        }
        userStore.put(name, password);
        loginState.put(name, false); // not logged in yet after register
        logger.info("User registered: name={}", name);
        return new UserLogin(name, password);
    }

    public boolean login(String name, String password) {
        if (!userStore.containsKey(name)) {
            logger.warn("Login attempted for unknown user: {}", name);
            return false;
        }
        boolean valid = userStore.get(name).equals(password);
        if (valid) {
            loginState.put(name, true); // mark as logged in
            logger.info("User logged in: name={}", name);
        } else {
            logger.warn("Invalid password for user: {}", name);
        }
        return valid;
    }

    public void logout(String name) {
        loginState.put(name, false); // mark as logged out
        logger.info("User logged out: name={}", name);
    }

    public boolean isLoggedIn(String name) {
        return loginState.getOrDefault(name, false);
    }
}