package fit.iuh.edu.donguyenkhang_20059731_15.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AuthController {

    @GetMapping("/login")
    public String login() {
        return "auth/login";
    }

    @GetMapping("/access-denied")
    public String accessDenied(Model model) {
        model.addAttribute("message", "You don't have permission to access this resource.");
        return "error/access-denied";
    }

    @GetMapping("/")
    public String home() {
        return "redirect:/books";
    }
}

