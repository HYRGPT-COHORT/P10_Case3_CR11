package com.deloitte.flightreservation.controller;

import com.deloitte.flightreservation.dto.FlightDTO;
import com.deloitte.flightreservation.exception.DuplicateFlightException;
import com.deloitte.flightreservation.model.Flight;
import com.deloitte.flightreservation.service.FlightService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.validation.Valid;
import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private FlightService flightService;

    @GetMapping("/dashboard")
    public ModelAndView dashboard(HttpSession session) {
        Object userObj = session.getAttribute("loggedInUser");
        if (userObj == null || !"ADMIN".equalsIgnoreCase(((com.deloitte.flightreservation.model.User)userObj).getRole())) {
            return new ModelAndView("redirect:/auth/login");
        }
        ModelAndView mav = new ModelAndView("admin/dashboard");
        mav.addObject("adminEmail", ((com.deloitte.flightreservation.model.User)userObj).getEmail());
        return mav;
    }

    @GetMapping("/addFlight")
    public ModelAndView showAddFlightForm(HttpSession session) {
        Object userObj = session.getAttribute("loggedInUser");
        if (userObj == null || !"ADMIN".equalsIgnoreCase(((com.deloitte.flightreservation.model.User)userObj).getRole())) {
            return new ModelAndView("redirect:/auth/login");
        }
        ModelAndView mav = new ModelAndView("admin/addFlight");
        mav.addObject("flightDTO", new FlightDTO());
        return mav;
    }

    @PostMapping("/addFlight")
    public ModelAndView addFlight(@Valid @ModelAttribute("flightDTO") FlightDTO flightDTO,
                                  BindingResult result, Model model, HttpSession session) {
        Object userObj = session.getAttribute("loggedInUser");
        if (userObj == null || !"ADMIN".equalsIgnoreCase(((com.deloitte.flightreservation.model.User)userObj).getRole())) {
            return new ModelAndView("redirect:/auth/login");
        }
        if (result.hasErrors()) {
            return new ModelAndView("admin/addFlight");
        }
        try {
            flightService.addFlight(flightDTO);
            model.addAttribute("success", "Flight added successfully!");
        } catch (DuplicateFlightException ex) {
            model.addAttribute("error", ex.getMessage());
            return new ModelAndView("admin/addFlight");
        }
        return new ModelAndView("redirect:/admin/viewFlights");
    }

    @GetMapping("/viewFlights")
    public ModelAndView viewFlights(HttpSession session) {
        Object userObj = session.getAttribute("loggedInUser");
        if (userObj == null || !"ADMIN".equalsIgnoreCase(((com.deloitte.flightreservation.model.User)userObj).getRole())) {
            return new ModelAndView("redirect:/auth/login");
        }
        List<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> upcomingJourneys = flightService.getUpcomingJourneyStatus();
        List<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> completedJourneys = flightService.getCompletedJourneyStatus();
        ModelAndView mav = new ModelAndView("admin/viewFlights");
        mav.addObject("upcomingJourneys", upcomingJourneys);
        mav.addObject("completedJourneys", completedJourneys);
        return mav;
    }
}
