package com.deloitte.flightreservation.exception;

import com.deloitte.flightreservation.exception.BookingException;
import com.deloitte.flightreservation.exception.DuplicateFlightException;
import com.deloitte.flightreservation.exception.UserAlreadyExistsException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;

/**
 * Global exception handler for the Flight Reservation System.
 * Handles all application-specific exceptions and provides
 * user-friendly error pages with appropriate error messages.
 */
@ControllerAdvice
public class GlobalExceptionHandler {

    private static final Logger logger = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    /**
     * Handles booking-related exceptions such as seat unavailability,
     * passenger limit violations, or booking validation failures.
     */
    @ExceptionHandler(BookingException.class)
    public ModelAndView handleBookingException(BookingException ex, HttpServletRequest request) {
        logger.error("Booking exception occurred at {}: {}", request.getRequestURI(), ex.getMessage());
        
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "Booking Error");
        mav.addObject("errorMessage", ex.getMessage());
        mav.addObject("errorDetails", "Please check your booking details and try again. " +
                                    "Ensure sufficient seats are available and passenger limit is not exceeded.");
        mav.addObject("requestUrl", request.getRequestURI());
        
        return mav;
    }

    /**
     * Handles duplicate flight number exceptions when flight already exists.
     */
    @ExceptionHandler(DuplicateFlightException.class)
    public ModelAndView handleDuplicateFlightException(DuplicateFlightException ex, HttpServletRequest request) {
        logger.error("Duplicate flight exception occurred at {}: {}", request.getRequestURI(), ex.getMessage());
        
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "Flight Registration Error");
        mav.addObject("errorMessage", ex.getMessage());
        mav.addObject("errorDetails", "Please use a different flight number. " +
                                    "Each flight must have a unique flight number in the system.");
        mav.addObject("requestUrl", request.getRequestURI());
        
        return mav;
    }

    /**
     * Handles duplicate user email exceptions during registration.
     */
    @ExceptionHandler(UserAlreadyExistsException.class)
    public ModelAndView handleUserAlreadyExistsException(UserAlreadyExistsException ex, HttpServletRequest request) {
        logger.error("User already exists exception occurred at {}: {}", request.getRequestURI(), ex.getMessage());
        
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "Registration Error");
        mav.addObject("errorMessage", ex.getMessage());
        mav.addObject("errorDetails", "Please use a different email address or try logging in if you already have an account.");
        mav.addObject("requestUrl", request.getRequestURI());
        
        return mav;
    }

    /**
     * Handles validation and argument exceptions such as invalid date formats,
     * invalid input parameters, or business rule violations.
     */
    @ExceptionHandler(IllegalArgumentException.class)
    public ModelAndView handleIllegalArgumentException(IllegalArgumentException ex, HttpServletRequest request) {
        logger.error("Validation exception occurred at {}: {}", request.getRequestURI(), ex.getMessage());
        
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "Validation Error");
        mav.addObject("errorMessage", ex.getMessage());
        mav.addObject("errorDetails", "Please correct the input and try again. " +
                                    "Ensure all required fields are filled with valid data.");
        mav.addObject("requestUrl", request.getRequestURI());
        
        return mav;
    }

    /**
     * Handles generic RuntimeException with user-friendly message.
     */
    @ExceptionHandler(RuntimeException.class)
    public ModelAndView handleRuntimeException(RuntimeException ex, HttpServletRequest request) {
        logger.error("Runtime exception occurred at {}: {}", request.getRequestURI(), ex.getMessage(), ex);
        
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "Application Error");
        mav.addObject("errorMessage", "An unexpected error occurred while processing your request.");
        mav.addObject("errorDetails", "Please try again later or contact system administrator if the problem persists.");
        mav.addObject("requestUrl", request.getRequestURI());
        
        return mav;
    }

    /**
     * Generic exception handler for all other unhandled exceptions.
     * This serves as a fallback to ensure users always see a proper error page.
     */
    @ExceptionHandler(Exception.class)
    public ModelAndView handleGenericException(Exception ex, HttpServletRequest request) {
        logger.error("Unexpected exception occurred at {}: {}", request.getRequestURI(), ex.getMessage(), ex);
        
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "System Error");
        mav.addObject("errorMessage", "An unexpected system error occurred.");
        mav.addObject("errorDetails", "Our technical team has been notified. Please try again later or contact support if the issue persists.");
        mav.addObject("requestUrl", request.getRequestURI());
        
        return mav;
    }
}