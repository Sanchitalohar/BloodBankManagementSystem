package com.bloodbank.controller;

import com.bloodbank.dao.UserDAO;
import com.bloodbank.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class AuthController {
    
    @Autowired
    private UserDAO userDAO;
    
    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }
    
    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session,
                        Model model) {
        
        User user = userDAO.login(username, password);
        
        if (user != null) {
            session.setAttribute("loggedInUser", user);
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole());
            return "redirect:/dashboard";
        } else {
            model.addAttribute("error", "Invalid username or password!");
            return "login";
        }
    }
    
    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }
    
    @PostMapping("/register")
    public String register(@RequestParam String username,
                           @RequestParam String email,
                           @RequestParam String password,
                           @RequestParam String confirmPassword,
                           @RequestParam String fullName,
                           Model model) {
        
        // Check if passwords match
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match!");
            return "register";
        }
        
        // Check if username already exists
        User existingUser = userDAO.findByUsername(username);
        if (existingUser != null) {
            model.addAttribute("error", "Username already exists!");
            return "register";
        }
        
        // Check if email already exists
        User existingEmail = userDAO.findByEmail(email);
        if (existingEmail != null) {
            model.addAttribute("error", "Email already registered!");
            return "register";
        }
        
        // Create new user
        User newUser = new User(username, email, password, fullName);
        userDAO.save(newUser);
        
        model.addAttribute("success", "Registration successful! Please login.");
        return "login";
    }
    
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}