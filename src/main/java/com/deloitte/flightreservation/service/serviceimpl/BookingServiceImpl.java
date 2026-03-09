package com.deloitte.flightreservation.service.serviceimpl;

import com.deloitte.flightreservation.service.BookingService;
import com.deloitte.flightreservation.dao.BookingDao;
import com.deloitte.flightreservation.dao.FlightDao;
import com.deloitte.flightreservation.dao.TicketDao;
import com.deloitte.flightreservation.dao.UserDao;
import com.deloitte.flightreservation.dto.BookingRequestDTO;
import com.deloitte.flightreservation.dto.BookingSessionDTO;
import com.deloitte.flightreservation.exception.BookingException;
import com.deloitte.flightreservation.model.Booking;
import com.deloitte.flightreservation.model.Flight;
import com.deloitte.flightreservation.model.Ticket;
import com.deloitte.flightreservation.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

/**
 * Implementation of BookingService.
 * Handles business logic for flight booking operations.
 */
@Service
@Transactional
public class BookingServiceImpl implements BookingService {

    @Autowired
    private BookingDao bookingDao;

    @Autowired
    private TicketDao ticketDao;

    @Autowired
    private FlightDao flightDao;

    @Autowired
    private UserDao userDao;

    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    @Override
    public Long createBooking(BookingRequestDTO bookingRequest, Long userId) throws BookingException {
        // Validate flight exists
        Flight flight = flightDao.findById(bookingRequest.getFlightId());
        if (flight == null) {
            throw new BookingException("Flight not found with ID: " + bookingRequest.getFlightId());
        }

        // Validate passenger limits
        if (bookingRequest.getSeats() > 10) {
            throw new BookingException("Cannot book more than 10 seats in a single booking");
        }

        if (bookingRequest.getSeats() <= 0) {
            throw new BookingException("Number of seats must be greater than 0");
        }

        // Validate seat availability
        validateSeatAvailability(bookingRequest.getFlightId(), 
                               bookingRequest.getJourneyDate(), 
                               bookingRequest.getSeats());

        // Create booking record
        Booking booking = new Booking();
        booking.setBookingDate(LocalDate.now());
        booking.setJourneyDate(LocalDate.parse(bookingRequest.getJourneyDate(), DATE_FORMATTER));
        booking.setSeats(bookingRequest.getSeats());
        booking.setTotalPrice(flight.getPricePerSeat() * bookingRequest.getSeats());
        booking.setStatus("CONFIRMED");
        booking.setFlightId(bookingRequest.getFlightId());
        booking.setUserId(userId);

        return bookingDao.createBooking(booking);
    }

    @Override
    public boolean cancelBooking(Long bookingId, Long userId) throws BookingException {
        Booking booking = bookingDao.getBookingById(bookingId);
        if (booking == null) {
            throw new BookingException("Booking not found with ID: " + bookingId);
        }

        // Verify ownership
        if (!booking.getUserId().equals(userId)) {
            throw new BookingException("Unauthorized: You can only cancel your own bookings");
        }

        // Check if booking can be cancelled (e.g., not already cancelled, journey not completed)
        if ("CANCELLED".equals(booking.getStatus())) {
            throw new BookingException("Booking is already cancelled");
        }

        if (booking.getJourneyDate().isBefore(LocalDate.now())) {
            throw new BookingException("Cannot cancel booking for past journeys");
        }

        // Update booking status
        boolean bookingUpdated = bookingDao.updateBookingStatus(bookingId, "CANCELLED");
        
        if (bookingUpdated) {
            // Update associated tickets
            List<Ticket> tickets = ticketDao.getTicketsByBooking(bookingId);
            for (Ticket ticket : tickets) {
                ticketDao.updateTicketStatus(ticket.getPnrNo(), "CANCELLED");
            }
        }

        return bookingUpdated;
    }

    @Override
    public Booking createBooking(BookingSessionDTO bookingSession, String userEmail) throws BookingException {
        // Get user by email
        User user = userDao.findByEmail(userEmail);
        if (user == null) {
            throw new BookingException("User not found with email: " + userEmail);
        }
        
        // Validate flight exists
        Flight flight = flightDao.findById(bookingSession.getFlightId());
        if (flight == null) {
            throw new BookingException("Flight not found with ID: " + bookingSession.getFlightId());
        }
        
        // Validate passenger details
        if (bookingSession.getPassengers() == null || bookingSession.getPassengers().isEmpty()) {
            throw new BookingException("At least one passenger is required");
        }
        
        if (bookingSession.getSeats() != bookingSession.getPassengers().size()) {
            throw new BookingException("Number of passengers must match the number of seats booked");
        }
        
        // Validate journey date is not in the past
        LocalDate journeyDate = LocalDate.parse(bookingSession.getJourneyDate(), DATE_FORMATTER);
        if (journeyDate.isBefore(LocalDate.now())) {
            throw new BookingException("Journey date cannot be in the past. Please select today or a future date.");
        }

        // Validate seat availability
        validateSeatAvailability(bookingSession.getFlightId(), 
                               bookingSession.getJourneyDate(), 
                               bookingSession.getSeats());
        
        // Create booking using DAO
        Booking booking = bookingDao.createBooking(bookingSession, userEmail);
        
        // Create tickets for passengers
        if (booking != null) {
            ticketDao.createTicket(booking, bookingSession.getPassengers());
        }
        
        return booking;
    }

    @Override
    public List<Booking> getBookingsByUser(Long userId) {
        return bookingDao.getBookingsByUser(userId);
    }

    @Override
    public Booking getBookingById(Long bookingId) {
        return bookingDao.getBookingById(bookingId);
    }

    @Override
    public List<Ticket> getTicketsByBooking(Long bookingId) {
        return ticketDao.getTicketsByBooking(bookingId);
    }

    @Override
    public boolean validateSeatAvailability(Long flightId, String journeyDate, int requestedSeats) 
            throws BookingException {
        
        Flight flight = flightDao.findById(flightId);
        if (flight == null) {
            throw new BookingException("Flight not found");
        }

        // Get current bookings for this flight and journey date
        int bookedSeats = bookingDao.getTotalSeatedPassengers(flightId, journeyDate);
        int availableSeats = flight.getCapacity() - bookedSeats;

        if (requestedSeats > availableSeats) {
            throw new BookingException(
                String.format("Insufficient seats available. Requested: %d, Available: %d", 
                            requestedSeats, availableSeats)
            );
        }

        return true;
    }
}