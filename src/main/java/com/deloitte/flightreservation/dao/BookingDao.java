package com.deloitte.flightreservation.dao;

import com.deloitte.flightreservation.dto.BookingSessionDTO;
import com.deloitte.flightreservation.model.Booking;
import java.util.List;

/**
 * Data Access Object for Booking entity.
 * Provides methods to perform CRUD operations on booking data.
 */
public interface BookingDao {
    
    /**
     * Creates a new booking record in the database.
     * @param booking the booking to create
     * @return the generated booking ID
     */
    Long createBooking(Booking booking);
    
    /**
     * Creates a new booking with passenger details.
     * @param bookingSession the booking session with flight and passenger details
     * @param userEmail the email of the user making the booking
     * @return the created booking object
     */
    Booking createBooking(BookingSessionDTO bookingSession, String userEmail);
    
    /**
     * Retrieves a booking by its ID.
     * @param bookingId the booking ID
     * @return the booking object
     */
    Booking getBookingById(Long bookingId);
    
    /**
     * Retrieves all bookings for a specific user.
     * @param userId the user ID
     * @return list of bookings
     */
    List<Booking> getBookingsByUser(Long userId);
    
    /**
     * Retrieves all bookings for a specific flight.
     * @param flightId the flight ID
     * @return list of bookings
     */
    List<Booking> getBookingsByFlight(Long flightId);
    
    /**
     * Calculates total seated passengers for a flight on specific journey date.
     * @param flightId the flight ID
     * @param journeyDate the journey date as string (yyyy-MM-dd)
     * @return total seated passengers
     */
    int getTotalSeatedPassengers(Long flightId, String journeyDate);
    
    /**
     * Updates booking status.
     * @param bookingId the booking ID
     * @param status the new status
     * @return true if update successful
     */
    boolean updateBookingStatus(Long bookingId, String status);
    
    /**
     * Retrieves all bookings.
     * @return list of all bookings
     */
    List<Booking> getAllBookings();
}