package com.deloitte.flightreservation.controller;

import com.deloitte.flightreservation.dto.BookingRequestDTO;
import com.deloitte.flightreservation.dto.FlightSearchDTO;
import com.deloitte.flightreservation.dto.BookingSessionDTO;
import com.deloitte.flightreservation.dto.PassengerDTO;
import com.deloitte.flightreservation.exception.BookingException;
import com.deloitte.flightreservation.model.Booking;
import com.deloitte.flightreservation.model.Flight;
import com.deloitte.flightreservation.model.Ticket;
import com.deloitte.flightreservation.model.User;
import com.deloitte.flightreservation.service.BookingService;
import com.deloitte.flightreservation.service.FlightService;
import com.deloitte.flightreservation.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

/**
 * Controller for user-specific operations including booking, 
 * viewing tickets, and user dashboard functionality.
 */
@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private BookingService bookingService;

    @Autowired
    private FlightService flightService;

    @Autowired
    private UserService userService;

//    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    /**
     * Display user search page with flight search functionality.
     */
    @GetMapping("/searchFlights")
    public String showSearchFlights(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

        model.addAttribute("user", loggedInUser);
        model.addAttribute("flightSearchDTO", new FlightSearchDTO());
        return "user/searchFlights";
    }

    /**
     * Handle flight search for logged-in users.
     */
    @PostMapping("/searchFlights")
    public String searchFlights(@ModelAttribute("flightSearchDTO") FlightSearchDTO searchDTO,
                               HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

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
            model.addAttribute("user", loggedInUser);
            return "user/searchFlights";
        }
        
        model.addAttribute("flights", filteredFlights);
        model.addAttribute("flightSearchDTO", searchDTO);
        model.addAttribute("searchPerformed", true);
        model.addAttribute("user", loggedInUser);
        
        return "user/searchFlights";
    }

    /**
     * Display user dashboard with quick access links.
     */
    @GetMapping("/dashboard")
    public String showDashboard(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

        model.addAttribute("user", loggedInUser);
        return "user/dashboard";
    }

    /**
     * Display user's booking history.
     */
    @GetMapping("/myBookings")
    public String showMyBookings(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

        List<Booking> userBookings = bookingService.getBookingsByUser(loggedInUser.getUserId());
        model.addAttribute("bookings", userBookings);
        model.addAttribute("user", loggedInUser);

        return "user/myBookings";
    }

    /**
     * View all tickets for a specific booking.
     */
    @GetMapping("/viewTickets/{bookingId}")
    public String viewTickets(@PathVariable Long bookingId, HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

        // Verify booking ownership
        Booking booking = bookingService.getBookingById(bookingId);
        if (booking == null || !booking.getUserId().equals(loggedInUser.getUserId())) {
            model.addAttribute("error", "Booking not found or access denied");
            return "error";
        }

        // Get tickets and flight details
        List<Ticket> tickets = bookingService.getTicketsByBooking(bookingId);
        Flight flight = flightService.getFlightById(booking.getFlightId());

        model.addAttribute("booking", booking);
        model.addAttribute("tickets", tickets);
        model.addAttribute("flight", flight);
        model.addAttribute("user", loggedInUser);

        return "user/viewTickets";
    }

    /**
     * Display flight booking form.
     */
    @GetMapping("/bookFlight")
    public String showBookingForm(@RequestParam Long flightId, 
                                 @RequestParam String journeyDate,
                                 @RequestParam int seats,
                                 HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

        Flight flight = flightService.getFlightById(flightId);
        if (flight == null) {
            model.addAttribute("error", "Flight not found");
            return "error";
        }

        // Store booking details in session
        BookingSessionDTO bookingSession = new BookingSessionDTO();
        bookingSession.setFlightId(flightId);
        bookingSession.setJourneyDate(journeyDate);
        bookingSession.setSeats(seats);
        bookingSession.setPricePerSeat(flight.getPricePerSeat()); // Fix: Set price per seat
        bookingSession.setPassengers(new ArrayList<>());

        // Initialize passenger list
        for (int i = 0; i < seats; i++) {
            bookingSession.getPassengers().add(new PassengerDTO());
        }

        session.setAttribute("bookingSession", bookingSession);

        model.addAttribute("flight", flight);
        model.addAttribute("journeyDate", journeyDate);
        model.addAttribute("seats", seats);
        model.addAttribute("bookingSession", bookingSession);

        return "user/bookingForm";
    }

    /**
     * Process booking form submission and create booking.
     */
    @PostMapping("/completeBooking")
    public String completeBooking(@ModelAttribute("bookingSession") @Valid BookingSessionDTO bookingSession,
                                 BindingResult bindingResult,
                                 HttpSession session,
                                 Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

        if (bindingResult.hasErrors()) {
            Flight flight = flightService.getFlightById(bookingSession.getFlightId());
            String journeyDate = bookingSession.getJourneyDate();
            int seats = bookingSession.getSeats();
            
            model.addAttribute("flight", flight);
            model.addAttribute("journeyDate", journeyDate);
            model.addAttribute("seats", seats);
            model.addAttribute("error", "Please check your passenger details and try again.");
            return "user/bookingForm";
        }

        try {
            // Validate passengers list
            if (bookingSession.getPassengers() == null || bookingSession.getPassengers().isEmpty()) {
                Flight flight = flightService.getFlightById(bookingSession.getFlightId());
                String journeyDate = bookingSession.getJourneyDate();
                int seats = bookingSession.getSeats();
                
                model.addAttribute("flight", flight);
                model.addAttribute("journeyDate", journeyDate);
                model.addAttribute("seats", seats);
                model.addAttribute("error", "At least one passenger is required.");
                return "user/bookingForm";
            }

            // Create booking using BookingSessionDTO approach
            Booking booking = bookingService.createBooking(bookingSession, loggedInUser.getEmail());

            // Clear session
            session.removeAttribute("bookingSession");

            // Add booking to model and redirect to confirmation
            Flight flight = flightService.getFlightById(bookingSession.getFlightId());
            model.addAttribute("booking", booking);
            model.addAttribute("flight", flight);
            model.addAttribute("user", loggedInUser);
            return "user/bookingConfirmation";

        } catch (Exception e) {
            Flight flight = flightService.getFlightById(bookingSession.getFlightId());
            String journeyDate = bookingSession.getJourneyDate();
            int seats = bookingSession.getSeats();
            
            model.addAttribute("flight", flight);
            model.addAttribute("journeyDate", journeyDate);
            model.addAttribute("seats", seats);
            model.addAttribute("error", "Booking failed: " + e.getMessage());
            return "user/bookingForm";
        }
    }

    /**
     * Display booking confirmation page.
     */
    @GetMapping("/bookingConfirmation/{bookingId}")
    public String showBookingConfirmation(@PathVariable Long bookingId, 
                                        HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

        // Get booking details
        Booking booking = bookingService.getBookingById(bookingId);
        if (booking == null) {
            model.addAttribute("error", "Booking not found");
            return "error";
        }

        // Get flight details
        Flight flight = flightService.getFlightById(booking.getFlightId());
        
        // Get tickets (if any)
        List<Ticket> tickets = bookingService.getTicketsByBooking(bookingId);

        model.addAttribute("booking", booking);
        model.addAttribute("flight", flight);
        model.addAttribute("tickets", tickets);
        model.addAttribute("user", loggedInUser);

        return "user/bookingConfirmation";
    }

    /**
     * Cancel a booking.
     */
    @PostMapping("/cancelBooking/{bookingId}")
    public String cancelBooking(@PathVariable Long bookingId, 
                               HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/auth/login";
        }

        try {
            boolean cancelled = bookingService.cancelBooking(bookingId, loggedInUser.getUserId());
            if (cancelled) {
                model.addAttribute("success", "Booking cancelled successfully");
            } else {
                model.addAttribute("error", "Failed to cancel booking");
            }
        } catch (BookingException e) {
            model.addAttribute("error", e.getMessage());
        }

        return "redirect:/user/myBookings";
    }
}