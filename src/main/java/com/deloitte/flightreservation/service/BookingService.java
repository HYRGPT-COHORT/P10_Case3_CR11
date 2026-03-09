package com.deloitte.flightreservation.service;

import com.deloitte.flightreservation.dto.BookingRequestDTO;
import com.deloitte.flightreservation.dto.BookingSessionDTO;
import com.deloitte.flightreservation.exception.BookingException;
import com.deloitte.flightreservation.model.Booking;
import com.deloitte.flightreservation.model.Ticket;

import java.util.List;

/**
 * Service interface for booking operations.
 * Provides business logic for flight booking, cancellation, and ticket management.
 */
public interface BookingService {
    
    /**
     * Creates a new flight booking with passenger tickets.
     * Validates seat availability and passenger limits.
     * 
     * @param bookingRequest the booking request details
     * @param userId the user ID making the booking
     * @return the generated booking ID
     * @throws BookingException if booking validation fails
     */
    Long createBooking(BookingRequestDTO bookingRequest, Long userId) throws BookingException;
    
    /**
     * Creates a new flight booking with passenger details.
     * Supports multiple passengers and detailed passenger information.
     * 
     * @param bookingSession the booking session with flight and passenger details
     * @param userEmail the email of the user making the booking
     * @return the created booking object
     * @throws BookingException if booking validation fails
     */
    Booking createBooking(BookingSessionDTO bookingSession, String userEmail) throws BookingException;
    
    /**
     * Cancels an existing booking and associated tickets.
     * Updates booking status to CANCELLED.
     * 
     * @param bookingId the booking ID to cancel
     * @param userId the user ID requesting cancellation
     * @return true if cancellation successful
     * @throws BookingException if booking not found or unauthorized
     */
    boolean cancelBooking(Long bookingId, Long userId) throws BookingException;
    
    /**
     * Retrieves all bookings for a specific user.
     * 
     * @param userId the user ID
     * @return list of user bookings
     */
    List<Booking> getBookingsByUser(Long userId);
    
    /**
     * Retrieves a specific booking by ID.
     * 
     * @param bookingId the booking ID
     * @return the booking object
     */
    Booking getBookingById(Long bookingId);
    
    /**
     * Retrieves all tickets for a specific booking.
     * 
     * @param bookingId the booking ID
     * @return list of tickets
     */
    List<Ticket> getTicketsByBooking(Long bookingId);
    
    /**
     * Validates seat availability for a flight on specific journey date.
     * 
     * @param flightId the flight ID
     * @param journeyDate the journey date as string (yyyy-MM-dd)
     * @param requestedSeats the number of seats requested
     * @return true if seats available
     * @throws BookingException if insufficient seats
     */
    boolean validateSeatAvailability(Long flightId, String journeyDate, int requestedSeats) 
            throws BookingException;
}