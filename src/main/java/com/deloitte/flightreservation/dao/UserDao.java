package com.deloitte.flightreservation.dao;

import com.deloitte.flightreservation.model.User;

public interface UserDao {

    void save(User user);

    User findByEmail(String email);

    User findById(Long userId);
}
