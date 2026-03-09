package com.deloitte.flightreservation.controller;

import com.deloitte.flightreservation.dto.LoginDTO;
import com.deloitte.flightreservation.dto.UserRegistrationDTO;
import com.deloitte.flightreservation.exception.UserAlreadyExistsException;
import com.deloitte.flightreservation.model.User;
import com.deloitte.flightreservation.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public ModelAndView loginPage() {
        ModelAndView mav = new ModelAndView("login");
        mav.addObject("loginDTO", new LoginDTO());
        return mav;
    }

    @PostMapping("/login")
    public ModelAndView doLogin(@ModelAttribute("loginDTO") LoginDTO dto, HttpSession session) {
        User user = userService.authenticate(dto);

        if (user == null) {
            ModelAndView mav = new ModelAndView("login");
            mav.addObject("loginDTO", dto);
            mav.addObject("error", "Invalid email or password");
            return mav;
        }

        session.setAttribute("loggedInUser", user);
        
        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            session.setAttribute("email", user.getEmail());
            return new ModelAndView("redirect:/admin/dashboard");
        }
        return new ModelAndView("redirect:/user/dashboard");
    }

    @GetMapping("/signup")
    public ModelAndView signupPage() {
        ModelAndView mav = new ModelAndView("signup");
        mav.addObject("userRegistrationDTO", new UserRegistrationDTO());
        return mav;
    }

    @PostMapping("/signup")
    public ModelAndView doSignup(@ModelAttribute("userRegistrationDTO") UserRegistrationDTO dto, HttpSession session) {
        if (dto.getRole() == null || dto.getRole().isEmpty() || (!"ADMIN".equalsIgnoreCase(dto.getRole()) && !"USER".equalsIgnoreCase(dto.getRole()))) {
            ModelAndView mav = new ModelAndView("signup");
            mav.addObject("userRegistrationDTO", dto);
            mav.addObject("error", "Please select a valid role.");
            return mav;
        }
        try {
            userService.register(dto);
            // After registration, redirect based on role
            if ("ADMIN".equalsIgnoreCase(dto.getRole())) {
                session.setAttribute("email", dto.getEmail());
                return new ModelAndView("redirect:/admin/dashboard");
            }
            return new ModelAndView("redirect:/auth/login");
        } catch (UserAlreadyExistsException ex) {
            ModelAndView mav = new ModelAndView("signup");
            mav.addObject("userRegistrationDTO", dto);
            mav.addObject("error", ex.getMessage());
            return mav;
        }
    }

    @GetMapping("/logout")
    public ModelAndView logout(HttpSession session) {
        if (session != null) session.invalidate();
        return new ModelAndView("redirect:/home");
    }
}