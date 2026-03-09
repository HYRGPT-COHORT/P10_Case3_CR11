package com.deloitte.flightreservation.service.serviceimpl;

import com.deloitte.flightreservation.service.UserService;
import com.deloitte.flightreservation.dao.UserDao;
import com.deloitte.flightreservation.dto.LoginDTO;
import com.deloitte.flightreservation.dto.UserRegistrationDTO;
import com.deloitte.flightreservation.exception.UserAlreadyExistsException;
import com.deloitte.flightreservation.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Autowired
    private BCryptPasswordEncoder passwordEncoder;

    @Override
    public User register(UserRegistrationDTO dto) {
        User existing = userDao.findByEmail(dto.getEmail());
        if (existing != null) {
            throw new UserAlreadyExistsException("Email already registered: " + dto.getEmail());
        }

        User user = new User();
        user.setEmail(dto.getEmail());
        user.setPassword(passwordEncoder.encode(dto.getPassword()));
        user.setRole(dto.getRole()); // use selected role

        userDao.save(user);

        // since save() returns void, re-fetch to return populated User
        return userDao.findByEmail(dto.getEmail());
    }

    @Override
    public User authenticate(LoginDTO dto) {
        User user = userDao.findByEmail(dto.getEmail());
        if (user == null) return null;

        boolean ok = passwordEncoder.matches(dto.getPassword(), user.getPassword());
        return ok ? user : null;
    }
}