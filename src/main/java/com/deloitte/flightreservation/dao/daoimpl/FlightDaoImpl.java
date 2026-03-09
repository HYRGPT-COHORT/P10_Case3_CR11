package com.deloitte.flightreservation.dao.daoimpl;

import com.deloitte.flightreservation.dao.FlightDao;
import com.deloitte.flightreservation.model.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.PropertySource;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
@PropertySource("classpath:queries.properties")
public class FlightDaoImpl implements FlightDao {
    @Value("${flight.upcomingJourneyStatus}")
    private String upcomingJourneyStatusQuery;

    @Value("${flight.completedJourneyStatus}")
    private String completedJourneyStatusQuery;

    private final RowMapper<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> journeyStatusRowMapper = (rs, rowNum) -> {
        com.deloitte.flightreservation.dto.FlightJourneyStatusDTO dto = new com.deloitte.flightreservation.dto.FlightJourneyStatusDTO();
        dto.setFlightNumber(rs.getString("flight_number"));
        dto.setJourneyDate(rs.getString("journey_date"));
        dto.setTotalPassengers(rs.getInt("total_passengers"));
        dto.setTotalBookings(rs.getInt("total_bookings"));
        dto.setTotalRevenue(rs.getDouble("total_revenue"));
        dto.setDaysUntilJourney(rs.getInt("days_until_journey"));
        return dto;
    };

    public List<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> getUpcomingJourneyStatus() {
        return jdbcTemplate.query(upcomingJourneyStatusQuery, journeyStatusRowMapper);
    }

    public List<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> getCompletedJourneyStatus() {
        return jdbcTemplate.query(completedJourneyStatusQuery, journeyStatusRowMapper);
    }

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // ── SQL queries injected from queries.properties ───────────
    @Value("${flight.insert}")
    private String insertQuery;

    @Value("${flight.findAll}")
    private String findAllQuery;

    @Value("${flight.findById}")
    private String findByIdQuery;

    @Value("${flight.findByFlightNumber}")
    private String findByFlightNumberQuery;

    @Value("${flight.findBySourceDest}")
    private String findBySourceDestQuery;

    @Value("${flight.updateCapacity}")
    private String updateCapacityQuery;

    @Value("${flight.findUpcomingWithBookings}")
    private String findUpcomingWithBookingsQuery;

    @Value("${flight.findCompletedWithBookings}")
    private String findCompletedWithBookingsQuery;

    // ── RowMapper ──────────────────────────────────────────────
    private final RowMapper<Flight> flightRowMapper = new RowMapper<Flight>() {
        @Override
        public Flight mapRow(ResultSet rs, int rowNum) throws SQLException {
            Flight flight = new Flight();
            flight.setFlightId(rs.getLong("flight_id"));
            flight.setFlightNumber(rs.getString("flight_number"));
            flight.setSource(rs.getString("source"));
            flight.setDestination(rs.getString("destination"));
            flight.setDepartureTime(rs.getString("departure_time"));
            flight.setArrivalTime(rs.getString("arrival_time"));
            flight.setCapacity(rs.getInt("capacity"));
            flight.setPricePerSeat(rs.getDouble("price_per_seat"));
            return flight;
        }
    };

    // ── DAO methods ────────────────────────────────────────────
    @Override
    public void save(Flight flight) {
        jdbcTemplate.update(insertQuery,
                flight.getFlightNumber(),
                flight.getSource(),
                flight.getDestination(),
                flight.getDepartureTime(),
                flight.getArrivalTime(),
                flight.getCapacity(),
                flight.getPricePerSeat());
    }

    @Override
    public Flight findById(Long flightId) {
        try {
            return jdbcTemplate.queryForObject(findByIdQuery, flightRowMapper, flightId);
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    public Flight findByFlightNumber(String flightNumber) {
        try {
            return jdbcTemplate.queryForObject(findByFlightNumberQuery, flightRowMapper, flightNumber);
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    public List<Flight> findAll() {
        return jdbcTemplate.query(findAllQuery, flightRowMapper);
    }

    @Override
    public List<Flight> findBySourceAndDestination(String source, String destination) {
        return jdbcTemplate.query(findBySourceDestQuery, flightRowMapper, source, destination);
    }

    @Override
    public void updateCapacity(Long flightId, int newCapacity) {
        jdbcTemplate.update(updateCapacityQuery, newCapacity, flightId);
    }

    @Override
    public List<Flight> findUpcomingFlightsWithBookings() {
        return jdbcTemplate.query(findUpcomingWithBookingsQuery, flightRowMapper);
    }

    @Override
    public List<Flight> findCompletedFlightsWithBookings() {
        return jdbcTemplate.query(findCompletedWithBookingsQuery, flightRowMapper);
    }
}
