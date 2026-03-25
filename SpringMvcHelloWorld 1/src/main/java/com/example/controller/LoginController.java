package com.example.controller;
import com.example.model.User;
import com.example.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    @GetMapping("/signup")
    public String showRegistrationForm() {
        return "signUpForm";
    }

    @PostMapping("/signup")
    public String registerUser(
            @RequestParam("name") String name,
            @RequestParam("password") String password,
            Model model) {

        User user = userService.registerUser(name, password);
        model.addAttribute("user", user);
        model.addAttribute("name", name);
        return "UserSummary";
    }

    // @GetMapping("/home")
    // public String index(){
    //     // Return the view name - ViewResolver will resolve this to /WEB-INF/views/hello.jsp
    //     return "index";
    // }
}
