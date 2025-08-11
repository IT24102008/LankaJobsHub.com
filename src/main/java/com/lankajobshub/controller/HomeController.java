package com.lankajobshub.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("title", "LankaJobsHub - Recruitment System");
        model.addAttribute("message", "Welcome to LankaJobsHub.com");
        return "home";
    }

    @GetMapping("/test")
    public String test() {
        return "Test endpoint working! LankaJobsHub is running successfully.";
    }
} 