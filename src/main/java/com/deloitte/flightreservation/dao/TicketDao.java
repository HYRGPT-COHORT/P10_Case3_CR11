package com.deloitte.flightreservation.dao;

import com.deloitte.flightreservation.dto.PassengerDTO;
import com.deloitte.flightreservation.model.Booking;
import com.deloitte.flightreservation.model.Ticket;
import java.util.List;

/**
 * Data Access Object for Ticket entity.
 * Provides methods to perform CRUD operations on ticket data.
 */
public interface TicketDao {
    
    /**
     * Creates a new ticket record in the database.
     * @param ticket the ticket to create
     * @return the generated PNR number
     */
    Long createTicket(Ticket ticket);
    
    /**
     * Creates tickets for all passengers in a booking.
     * @param booking the booking object
     * @param passengers the list of passengers
     * @return the primary ticket object
     */
    Ticket createTicket(Booking booking, List<PassengerDTO> passengers);
    
    /**
     * Retrieves a ticket by its PNR number.
     * @param pnrNo the PNR number
     * @return the ticket object
     */
    Ticket getTicketByPnr(Long pnrNo);
    
    /**
     * Retrieves all tickets for a specific booking.
     * @param bookingId the booking ID
     * @return list of tickets
     */
    List<Ticket> getTicketsByBooking(Long bookingId);
    
    /**
     * Updates ticket status.
     * @param pnrNo the PNR number
     * @param status the new status
     * @return true if update successful
     */
    boolean updateTicketStatus(Long pnrNo, String status);
    
    /**
     * Retrieves all tickets.
     * @return list of all tickets
     */
    List<Ticket> getAllTickets();
}
