package com.deloitte.flightreservation.service;

import com.deloitte.flightreservation.dto.LoginDTO;
import com.deloitte.flightreservation.dto.UserRegistrationDTO;
import com.deloitte.flightreservation.model.User;

public interface UserService {
    User register(UserRegistrationDTO dto);
    User authenticate(LoginDTO dto);
}