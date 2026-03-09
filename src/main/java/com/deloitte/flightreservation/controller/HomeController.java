package com.deloitte.flightreservation.controller;

import com.deloitte.flightreservation.dto.FlightSearchDTO;
import com.deloitte.flightreservation.model.Flight;
import com.deloitte.flightreservation.service.FlightService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;
import java.util.ArrayList;

@Controller
public class HomeController {

    @Autowired
    private FlightService flightService;

    @GetMapping({"/", "/home"})
    public ModelAndView home() {
        ModelAndView mav = new ModelAndView("home");
        System.out.println("HomeController: Serving home page");
        mav.addObject("flightSearchDTO", new FlightSearchDTO());
        return mav;
    }

    @PostMapping("/searchFlights")
    public String searchFlights(@ModelAttribute("flightSearchDTO") FlightSearchDTO searchDTO, Model model) {
        List<Flight> allFlights = flightService.getAllFlights();
        List<Flight> filteredFlights = new ArrayList<>();
        
        // Filter flights by source and destination if provided
        if (searchDTO.getSource() != null && !searchDTO.getSource().trim().isEmpty() &&
            searchDTO.getDestination() != null && !searchDTO.getDestination().trim().isEmpty()) {
            
            String source = searchDTO.getSource().trim().toLowerCase();
            String destination = searchDTO.getDestination().trim().toLowerCase();
            
            for (Flight flight : allFlights) {
                if (flight.getSource().toLowerCase().contains(source) && 
                    flight.getDestination().toLowerCase().contains(destination)) {
                    filteredFlights.add(flight);
                }
            }
        } else {
            model.addAttribute("flightSearchDTO", searchDTO);
            model.addAttribute("searchError", "Please enter the source and destination to search.");
            return "home";
        }
        
        model.addAttribute("flights", filteredFlights);
        model.addAttribute("flightSearchDTO", searchDTO);
        model.addAttribute("searchPerformed", true);
        
        return "home";
    }
}
