package com.deloitte.flightreservation.dao;

import com.deloitte.flightreservation.dto.FlightJourneyStatusDTO;
import com.deloitte.flightreservation.model.Flight;

import java.util.List;

public interface FlightDao {

    void save(Flight flight);

    Flight findById(Long flightId);

    Flight findByFlightNumber(String flightNumber);

    List<Flight> findAll();

    List<Flight> findBySourceAndDestination(String source, String destination);

    void updateCapacity(Long flightId, int newCapacity);

    List<Flight> findUpcomingFlightsWithBookings();
    List<Flight> findCompletedFlightsWithBookings();

    List<FlightJourneyStatusDTO> getCompletedJourneyStatus();

    List<FlightJourneyStatusDTO> getUpcomingJourneyStatus();
}
