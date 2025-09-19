package com.example.Parking.controller;

import com.example.Parking.model.User;
import com.example.Parking.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;


@Controller
public class AuthController {


    private static final Logger logger = LogManager.getLogger(AuthController.class);


    @Autowired
    private UserService userService;

    @PostMapping("/register")
    public String register(@ModelAttribute User user, Model model) {
        try {
            userService.registerUser(user);

            return "redirect:/login";
        } catch (RuntimeException e) {
            model.addAttribute("errorMessage", e.getMessage());
            return "register"; // Stay on registration page with error
        }
    }


    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpServletRequest request,
                        Model model) {


        String status = userService.validateLogin(email, password);

        if (!status.equals("SUCCESS")) {
            model.addAttribute("errorMessage", status);

            return "login";
        }

        User user = userService.findByEmail(email);
        request.getSession().setAttribute("user", user);


        if (user.getRole().name().equals("ADMIN")) {
            logger.info("Admin logged in");
            return "redirect:/adminDashboard";
        } else {
            logger.info("Employee logged in");
            return "redirect:/employeeDashboard";
        }
    }


    @GetMapping("/logout")
    public String logout(HttpServletRequest request) {
        request.getSession().invalidate();
        logger.info("user log out");
        return "redirect:/login";
    }

    @GetMapping("/login")
    public String showLogin() {
        return "login";
    }

    @GetMapping("/register")
    public String showRegister() {
        return "register";
    }
    @GetMapping("/adminDashboard")
    public String adminDashboard(HttpServletRequest request, Model model) {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !user.getRole().name().equals("ADMIN")) {
            return "redirect:/login";
        }

        model.addAttribute("empName", user.getName());
        model.addAttribute("empId", user.getEmp_id());
        return "adminDashboard";
    }

    @GetMapping("/employeeDashboard")
    public String employeeDashboard(HttpServletRequest request, Model model) {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !user.getRole().name().equals("EMPLOYEE")) {
            return "redirect:/login";
        }

        model.addAttribute("empName", user.getName());
        model.addAttribute("empId", user.getEmp_id());
        return "employeeDashboard";
    }

}
