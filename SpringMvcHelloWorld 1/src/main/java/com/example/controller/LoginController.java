package com.example.controller;

import com.example.service.LoginService;
import jakarta.servlet.http.HttpSession;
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
            loginService.register(name, password);
            logger.info("User registered: {}", name);
            return "redirect:/login";
        } catch (Exception e) {
            logger.error("Signup failed: {}", e.getMessage(), e);
            model.addAttribute("errorMessage", "Signup failed. Username may already exist.");
            return "signUpForm";
        }
    }

    @GetMapping("/login")
    public String showLoginPage() {
        return "loginForm";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam("name") String name,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {
        boolean success = loginService.login(name, password);
        if (success) {
            session.setAttribute("loggedInUser", name);
            logger.info("Login success: {}", name);
            return "redirect:/register";
        }
        model.addAttribute("errorMessage", "Invalid username or password.");
        return "loginForm";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        String name = (String) session.getAttribute("loggedInUser");
        if (name != null) {
            loginService.logout(name);
            logger.info("User logged out: {}", name);
        }
        session.invalidate();
        return "redirect:/login";
    }
}