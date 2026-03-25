package com.example.service;

import com.example.model.User;
import org.springframework.stereotype.Service;

@Service
public class UserService {


    public User registerUser(String name, String password) {
        return new User(name, password);
    }
}