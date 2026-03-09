package com.deloitte.flightreservation.exception;

/**
 * Exception thrown when booking operations fail.
 * Scenarios include insufficient seats, passenger limit exceeded, 
 * or booking validation errors.
 */
public class BookingException extends Exception {

    public BookingException() {
        super();
    }

    public BookingException(String message) {
        super(message);
    }

    public BookingException(String message, Throwable cause) {
        super(message, cause);
    }

    public BookingException(Throwable cause) {
        super(cause);
    }
}