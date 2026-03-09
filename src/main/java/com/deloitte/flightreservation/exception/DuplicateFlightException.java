package com.deloitte.flightreservation.exception;

public class DuplicateFlightException extends RuntimeException {
    public DuplicateFlightException(String message) {
        super(message);
    }

    public DuplicateFlightException(String message, Throwable cause) {
        super(message, cause);
    }
}