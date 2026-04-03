package com.example.controller;

import com.example.model.UserLogin;
import com.example.service.LoginService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class LoginController {

    private static final Logger logger = LoggerFactory.getLogger(LoginController.class);

    @Autowired
    private LoginService loginService;

    @GetMapping("/login")
    public String showLoginForm() {
        return "loginForm";
    }

    @GetMapping("/signup")
    public String showSignupForm() {
        return "signUpForm";
    }

    @PostMapping("/signup")
    public String registerUser(
            @RequestParam("name") String name,
            @RequestParam("password") String password,
            Model model) {

        try {
            UserLogin userLogin = loginService.register(name, password);
            logger.info("User signed up: name={}", name);

            model.addAttribute("userLogin", userLogin);
            return "loginForm";
        } catch (Exception e) {
            logger.error("Error during signup: {}", e.getMessage(), e);
            model.addAttribute("errorMessage", "Signup failed. Please try again.");
            return "signUpForm";
        }
    }

    @PostMapping("/login")
    public String loginUser(
            @RequestParam("name") String name,
            @RequestParam("password") String password,
            Model model) {

        try {
            boolean valid = loginService.login(name, password);

            if (!valid) {
                model.addAttribute("errorMessage", "Invalid name or password.");
                return "loginForm";
            }

            logger.info("User logged in: name={}", name);
            return "redirect:/user";
        } catch (Exception e) {
            logger.error("Error during login: {}", e.getMessage(), e);
            model.addAttribute("errorMessage", "Login failed. Please try again.");
            return "loginForm";
        }
    }
}