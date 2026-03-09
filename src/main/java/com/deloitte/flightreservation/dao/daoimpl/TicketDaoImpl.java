package com.deloitte.flightreservation.dao.daoimpl;

import com.deloitte.flightreservation.dao.TicketDao;
import com.deloitte.flightreservation.dto.PassengerDTO;
import com.deloitte.flightreservation.model.Booking;
import com.deloitte.flightreservation.model.Ticket;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.PreparedStatementCreator;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.*;
import java.time.LocalDate;
import java.util.List;

/**
 * Implementation of TicketDao using Spring JDBC.
 * Handles all ticket-related database operations.
 */
@Repository
public class TicketDaoImpl implements TicketDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Value("${ticket.insert}")
    private String insertTicketQuery;

    @Value("${ticket.findById}")
    private String findByIdQuery;

    @Value("${ticket.findByBooking}")
    private String findByBookingQuery;

    @Value("${ticket.updateStatus}")
    private String updateStatusQuery;

    @Value("${ticket.findAll}")
    private String findAllQuery;

    private final RowMapper<Ticket> ticketRowMapper = (rs, rowNum) -> {
        Ticket ticket = new Ticket();
        ticket.setPnrNo(rs.getLong("pnr_no"));
        ticket.setPassengerName(rs.getString("passenger_name"));
        ticket.setGender(rs.getString("gender"));
        ticket.setAge(rs.getInt("age"));
        ticket.setJourneyDate(rs.getDate("journey_date").toLocalDate());
        ticket.setSeatNo(rs.getString("seat_no"));
        ticket.setBookingId(rs.getLong("booking_id"));
        ticket.setStatus(rs.getString("status"));
        return ticket;
    };

    @Override
    public Long createTicket(Ticket ticket) {
        KeyHolder keyHolder = new GeneratedKeyHolder();

        PreparedStatementCreator psc = connection -> {
            PreparedStatement ps = connection.prepareStatement(insertTicketQuery, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, ticket.getPassengerName());
            ps.setString(2, ticket.getGender());
            ps.setInt(3, ticket.getAge());
            ps.setDate(4, Date.valueOf(ticket.getJourneyDate()));
            ps.setString(5, ticket.getSeatNo());
            ps.setLong(6, ticket.getBookingId());
            ps.setString(7, ticket.getStatus());
            return ps;
        };

        jdbcTemplate.update(psc, keyHolder);
        return keyHolder.getKey().longValue();
    }

    @Override
    public Ticket getTicketByPnr(Long pnrNo) {
        List<Ticket> tickets = jdbcTemplate.query(findByIdQuery, ticketRowMapper, pnrNo);
        return tickets.isEmpty() ? null : tickets.get(0);
    }

    @Override
    public List<Ticket> getTicketsByBooking(Long bookingId) {
        return jdbcTemplate.query(findByBookingQuery, ticketRowMapper, bookingId);
    }

    @Override
    public boolean updateTicketStatus(Long pnrNo, String status) {
        int rowsAffected = jdbcTemplate.update(updateStatusQuery, status, pnrNo);
        return rowsAffected > 0;
    }

    @Override
    public List<Ticket> getAllTickets() {
        return jdbcTemplate.query(findAllQuery, ticketRowMapper);
    }

    @Override
    public Ticket createTicket(Booking booking, List<PassengerDTO> passengers) {
        if (passengers == null || passengers.isEmpty()) {
            return null;
        }
        
        Ticket primaryTicket = null;
        
        // Create a ticket for each passenger
        for (int i = 0; i < passengers.size(); i++) {
            PassengerDTO passenger = passengers.get(i);
            
            Ticket ticket = new Ticket();
            ticket.setPassengerName(passenger.getPassengerName());
            ticket.setGender(passenger.getGender());
            ticket.setAge(passenger.getAge());
            ticket.setJourneyDate(booking.getJourneyDate());
            ticket.setSeatNo("S" + (i + 1)); // Simple seat assignment
            ticket.setBookingId(booking.getBookingId());
            ticket.setStatus("CONFIRMED");
            
            // Create the ticket
            Long pnrNo = createTicket(ticket);
            ticket.setPnrNo(pnrNo);
            
            // Keep the first ticket as primary
            if (i == 0) {
                primaryTicket = ticket;
            }
        }
        
        return primaryTicket;
    }
}