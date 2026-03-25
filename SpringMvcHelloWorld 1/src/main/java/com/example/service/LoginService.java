package com.example.service;

import com.example.model.UserLogin;
import org.springframework.stereotype.Service;

@Service
public class LoginService {

    public UserLogin UserLogin(String name, String email, String contactNumber, String position) {
        return new UserLogin(name, email, contactNumber, position);
    }
}
