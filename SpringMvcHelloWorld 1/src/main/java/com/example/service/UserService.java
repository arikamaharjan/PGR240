package com.example.service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;
import com.example.model.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class UserService {

    private static final Logger logger = LoggerFactory.getLogger(UserService.class);

    @Autowired
    private UserDAO userDAO;

    public User registerUser(String name, String email, String contactNumber, String position) {
        UserDTO dto = new UserDTO(name, email, contactNumber, position);
        UserDTO saved = userDAO.save(dto);

        User user = new User(saved.getName(), saved.getEmail(), saved.getContactNumber(), saved.getPosition());
        user.setId(saved.getId());
        return user;
    }

    public List<User> getAllUsers() {
        return userDAO.findAll().stream().map(dto -> {
            User user = new User(dto.getName(), dto.getEmail(), dto.getContactNumber(), dto.getPosition());
            user.setId(dto.getId());
            return user;
        }).collect(Collectors.toList());
    }

    public User getUserById(Long id) {
        UserDTO dto = userDAO.findById(id);

        if (dto == null) {
            return null;
        }

        User user = new User(dto.getName(), dto.getEmail(), dto.getContactNumber(), dto.getPosition());
        user.setId(dto.getId());
        return user;
    }

    public User updateUser(Long id, User user) {
        UserDTO dto = new UserDTO(user.getName(), user.getEmail(), user.getContactNumber(), user.getPosition());
        UserDTO updated = userDAO.update(id, dto);

        if (updated == null) {
            return null;
        }

        User updatedUser = new User(updated.getName(), updated.getEmail(), updated.getContactNumber(), updated.getPosition());
        updatedUser.setId(updated.getId());
        return updatedUser;
    }

    public boolean deleteUser(Long id) {
        return userDAO.delete(id);
    }
}