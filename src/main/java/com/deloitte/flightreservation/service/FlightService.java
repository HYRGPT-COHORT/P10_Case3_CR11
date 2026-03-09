package com.deloitte.flightreservation.service;

import com.deloitte.flightreservation.dto.FlightDTO;
import com.deloitte.flightreservation.model.Flight;

import java.util.List;

public interface FlightService {
    void addFlight(FlightDTO dto);
    Flight getFlightById(Long flightId);
    List<Flight> getUpcomingFlights();
    List<Flight> getCompletedFlights();
    List<Flight> getAllFlights();
    List<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> getUpcomingJourneyStatus();
    List<com.deloitte.flightreservation.dto.FlightJourneyStatusDTO> getCompletedJourneyStatus();
}