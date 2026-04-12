package com.example.controller;

import com.example.model.UserLogin;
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

    @GetMapping("/login")
    public String showLoginPage() {
        return "signUpForm";
    }

    @PostMapping("/login")
    public String login(@RequestParam("name") String name,
                        @RequestParam("password") String password,
                        HttpSession session,
                        Model model) {
        boolean success = loginService.login(name, password);
        
        if (success) {
            session.setAttribute("loggedInUser", name);
            logger.info("Login success, redirecting home: {}", name);
            return "redirect:/";  // ← goes to HomeController → index.jsp
        }
        session.setAttribute("name", name);
        model.addAttribute("errorMessage", "Invalid name or password");
        return "redirect:/";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        String name = (String) session.getAttribute("loggedInUser");
        if (name != null) {
            loginService.logout(name);
        }
        session.invalidate();
        return "redirect:/login";  // ← fix: was "redirect:/"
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
            return "loginForm";  // shows registration summary
        } catch (Exception e) {
            logger.error("Error during signup: {}", e.getMessage(), e);
            model.addAttribute("errorMessage", "Signup failed. Please try again.");
            return "signUpForm";
        }
    }
}