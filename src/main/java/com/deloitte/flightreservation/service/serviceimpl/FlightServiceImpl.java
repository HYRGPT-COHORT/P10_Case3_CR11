package com.deloitte.flightreservation.service.serviceimpl;

import com.deloitte.flightreservation.service.FlightService;
import com.deloitte.flightreservation.dao.FlightDao;
import com.deloitte.flightreservation.dto.FlightDTO;
import com.deloitte.flightreservation.exception.DuplicateFlightException;
import com.deloitte.flightreservation.model.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class FlightServiceImpl implements FlightService {
    @Override
    public List<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> getUpcomingJourneyStatus() {
        return flightDao.getUpcomingJourneyStatus();
    }

    @Override
    public List<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> getCompletedJourneyStatus() {
        return flightDao.getCompletedJourneyStatus();
    }

    @Autowired
    private FlightDao flightDao;
    
    @Override
    public List<Flight> getAllFlights() {
        return flightDao.findAll();
    }

    @Override
    public Flight getFlightById(Long flightId) {
        return flightDao.findById(flightId);
    }

    private static final int DEFAULT_CAPACITY = 20;

    

    @Override
    public void addFlight(FlightDTO dto) {
        Flight flight = new Flight();
        flight.setFlightNumber(trim(dto.getFlightNumber()));
        flight.setSource(trim(dto.getSource()));
        flight.setDestination(trim(dto.getDestination()));
        String depTime = trim(dto.getDepartureTime());
        String arrTime = trim(dto.getArrivalTime());

        // Validate HH:mm format
        java.util.regex.Pattern timePattern = java.util.regex.Pattern.compile("^([01]\\d|2[0-3]):[0-5]\\d$");
        if (depTime == null || !timePattern.matcher(depTime).matches()) {
            throw new IllegalArgumentException("Invalid departure time format. Use HH:mm (e.g. 09:30).");
        }
        if (arrTime == null || !timePattern.matcher(arrTime).matches()) {
            throw new IllegalArgumentException("Invalid arrival time format. Use HH:mm (e.g. 14:00).");
        }

        flight.setDepartureTime(depTime);
        flight.setArrivalTime(arrTime);

        Integer cap = dto.getCapacity();
        if (cap == null || cap == 0) cap = DEFAULT_CAPACITY;
        flight.setCapacity(cap);

        Double price = dto.getPricePerSeat();
        flight.setPricePerSeat(price == null ? 0.0 : price);

        // Optional fast-fail before insert (still keep DB unique constraint)
        Flight existing = flightDao.findByFlightNumber(flight.getFlightNumber());
        if (existing != null) {
            throw new DuplicateFlightException("Flight number already exists: " + flight.getFlightNumber());
        }

        try {
            flightDao.save(flight);
        } catch (DataIntegrityViolationException ex) {
            // If DB has UNIQUE(flight_number), this covers race conditions too
            throw new DuplicateFlightException("Duplicate flight number: " + flight.getFlightNumber(), ex);
        }
    }

    @Override
    public List<Flight> getUpcomingFlights() {
        return flightDao.findUpcomingFlightsWithBookings();
    }

    @Override
    public List<Flight> getCompletedFlights() {
        return flightDao.findCompletedFlightsWithBookings();
    }

    private String trim(String s) {
        return s == null ? null : s.trim();
    }
}