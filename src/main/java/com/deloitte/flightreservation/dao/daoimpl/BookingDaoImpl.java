package com.deloitte.flightreservation.dao.daoimpl;

import com.deloitte.flightreservation.dao.BookingDao;
import com.deloitte.flightreservation.dto.BookingSessionDTO;
import com.deloitte.flightreservation.model.Booking;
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
 * Implementation of BookingDao using Spring JDBC.
 * Handles all booking-related database operations.
 */
@Repository
public class BookingDaoImpl implements BookingDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Value("${booking.insert}")
    private String insertBookingQuery;

    @Value("${booking.findById}")
    private String findByIdQuery;

    @Value("${booking.findByUser}")
    private String findByUserQuery;

    @Value("${booking.findByFlight}")
    private String findByFlightQuery;

    @Value("${booking.sumSeats}")
    private String sumSeatsQuery;

    @Value("${booking.updateStatus}")
    private String updateStatusQuery;

    @Value("${booking.findAll}")
    private String findAllQuery;

    private final RowMapper<Booking> bookingRowMapper = (rs, rowNum) -> {
        Booking booking = new Booking();
        booking.setBookingId(rs.getLong("booking_id"));
        booking.setBookingDate(rs.getDate("booking_date").toLocalDate());
        booking.setJourneyDate(rs.getDate("journey_date").toLocalDate());
        booking.setSeats(rs.getInt("seats"));
        booking.setTotalPrice(rs.getDouble("total_price"));
        booking.setStatus(rs.getString("status"));
        booking.setFlightId(rs.getLong("flight_id"));
        booking.setUserId(rs.getLong("user_id"));
        return booking;
    };

    @Override
    public Long createBooking(Booking booking) {
        KeyHolder keyHolder = new GeneratedKeyHolder();

        PreparedStatementCreator psc = connection -> {
            PreparedStatement ps = connection.prepareStatement(insertBookingQuery, Statement.RETURN_GENERATED_KEYS);
            ps.setDate(1, Date.valueOf(booking.getBookingDate()));
            ps.setDate(2, Date.valueOf(booking.getJourneyDate()));
            ps.setInt(3, booking.getSeats());
            ps.setDouble(4, booking.getTotalPrice());
            ps.setString(5, booking.getStatus());
            ps.setLong(6, booking.getFlightId());
            ps.setLong(7, booking.getUserId());
            return ps;
        };

        jdbcTemplate.update(psc, keyHolder);
        return keyHolder.getKey().longValue();
    }

    @Override
    public Booking getBookingById(Long bookingId) {
        List<Booking> bookings = jdbcTemplate.query(findByIdQuery, bookingRowMapper, bookingId);
        return bookings.isEmpty() ? null : bookings.get(0);
    }

    @Override
    public List<Booking> getBookingsByUser(Long userId) {
        return jdbcTemplate.query(findByUserQuery, bookingRowMapper, userId);
    }

    @Override
    public List<Booking> getBookingsByFlight(Long flightId) {
        return jdbcTemplate.query(findByFlightQuery, bookingRowMapper, flightId);
    }

    @Override
    public int getTotalSeatedPassengers(Long flightId, String journeyDate) {
        Integer result = jdbcTemplate.queryForObject(sumSeatsQuery, Integer.class, flightId, journeyDate);
        return result != null ? result : 0;
    }

    @Override
    public boolean updateBookingStatus(Long bookingId, String status) {
        int rowsAffected = jdbcTemplate.update(updateStatusQuery, status, bookingId);
        return rowsAffected > 0;
    }

    @Override
    public List<Booking> getAllBookings() {
        return jdbcTemplate.query(findAllQuery, bookingRowMapper);
    }

    @Override
    public Booking createBooking(BookingSessionDTO bookingSession, String userEmail) {
        // Get user_id from email
        String userSql = "SELECT user_id FROM user WHERE email = ?";
        Long userId = jdbcTemplate.queryForObject(userSql, Long.class, userEmail);
        
        // Calculate total price
        double totalPrice = bookingSession.getPricePerSeat() * bookingSession.getSeats();
        
        // Parse journey date from string to LocalDate (handle different formats)
        final LocalDate journeyDate = parseJourneyDate(bookingSession.getJourneyDate());
        
        // Insert booking record
        KeyHolder keyHolder = new GeneratedKeyHolder();
        PreparedStatementCreator psc = connection -> {
            PreparedStatement ps = connection.prepareStatement(
                "INSERT INTO booking (booking_date, journey_date, seats, total_price, status, flight_id, user_id) VALUES (?, ?, ?, ?, ?, ?, ?)", 
                Statement.RETURN_GENERATED_KEYS);
            ps.setDate(1, Date.valueOf(LocalDate.now()));
            ps.setDate(2, Date.valueOf(journeyDate));
            ps.setInt(3, bookingSession.getSeats());
            ps.setDouble(4, totalPrice);
            ps.setString(5, "CONFIRMED");
            ps.setLong(6, bookingSession.getFlightId());
            ps.setLong(7, userId);
            return ps;
        };
        
        jdbcTemplate.update(psc, keyHolder);
        Long bookingId = keyHolder.getKey().longValue();
        
        // Retrieve and return the created booking
        return getBookingById(bookingId);
    }
    
    private LocalDate parseJourneyDate(String dateString) {
        try {
            // Try yyyy-MM-dd format first (HTML5 date input)
            return LocalDate.parse(dateString);
        } catch (Exception e) {
            try {
                // Try MM/dd/yyyy format
                return LocalDate.parse(dateString,
                        java.time.format.DateTimeFormatter.ofPattern("MM/dd/yyyy"));
            } catch (Exception e2) {
                // Default to today if parsing fails
                return LocalDate.now();
            }
        }
    }
}