package com.deloitte.flightreservation.dao.daoimpl;

import com.deloitte.flightreservation.dao.UserDao;
import com.deloitte.flightreservation.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.PropertySource;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;

@Repository
@PropertySource("classpath:queries.properties")
public class UserDaoImpl implements UserDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // SQL queries injected from queries.properties
    @Value("${user.insert}")
    private String insertQuery;

    @Value("${user.findByEmail}")
    private String findByEmailQuery;

    @Value("${user.findById}")
    private String findByIdQuery;

    // RowMapper
    private final RowMapper<User> userRowMapper = new RowMapper<User>() {
        @Override
        public User mapRow(ResultSet rs, int rowNum) throws SQLException {
            User user = new User();
            user.setUserId(rs.getLong("user_id"));
            user.setEmail(rs.getString("email"));
            user.setPassword(rs.getString("password"));
            user.setRole(rs.getString("role"));
            return user;
        }
    };

    // DAO methods 
    @Override
    public void save(User user) {
        jdbcTemplate.update(insertQuery,
                user.getEmail(),
                user.getPassword(),
                user.getRole());
    }

    @Override
    public User findByEmail(String email) {
        try {
            return jdbcTemplate.queryForObject(findByEmailQuery, userRowMapper, email);
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    public User findById(Long userId) {
        try {
            return jdbcTemplate.queryForObject(findByIdQuery, userRowMapper, userId);
        } catch (Exception e) {
            return null;
        }
    }
}
