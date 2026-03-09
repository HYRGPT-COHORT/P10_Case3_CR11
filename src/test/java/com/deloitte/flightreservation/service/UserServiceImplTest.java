package com.deloitte.flightreservation.service;

import com.deloitte.flightreservation.dao.UserDao;
import com.deloitte.flightreservation.dto.LoginDTO;
import com.deloitte.flightreservation.dto.UserRegistrationDTO;
import com.deloitte.flightreservation.exception.UserAlreadyExistsException;
import com.deloitte.flightreservation.model.User;
import com.deloitte.flightreservation.service.serviceimpl.UserServiceImpl;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

import static org.assertj.core.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

/**
 * Unit tests for {@link UserServiceImpl} – covers register and authenticate
 * logic that backs the Login and Sign-Up screens.
 *
 * Dependencies are fully mocked: no database, no network, no Spring context.
 */
class UserServiceImplTest {

    @Mock
    private UserDao userDao;

    @Mock
    private BCryptPasswordEncoder passwordEncoder;

    @InjectMocks
    private UserServiceImpl userService;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    // ── register() ────────────────────────────────────────────────────────────

    @Test
    @DisplayName("register – new email → saved user is returned")
    void register_newEmail_savesAndReturnsUser() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("alice@example.com");
        dto.setPassword("secret");
        dto.setRole("USER");

        User saved = new User();
        saved.setEmail("alice@example.com");
        saved.setRole("USER");
        saved.setPassword("hashed");

        // First call (existence check) → null; second call (re-fetch) → saved
        when(userDao.findByEmail("alice@example.com")).thenReturn(null).thenReturn(saved);
        when(passwordEncoder.encode("secret")).thenReturn("hashed");

        User result = userService.register(dto);

        verify(userDao).save(any(User.class));
        assertThat(result).isNotNull();
        assertThat(result.getEmail()).isEqualTo("alice@example.com");
        assertThat(result.getRole()).isEqualTo("USER");
    }

    @Test
    @DisplayName("register – admin role → saved admin is returned")
    void register_adminRole_savesAndReturnsAdmin() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("admin@example.com");
        dto.setPassword("adminpass");
        dto.setRole("ADMIN");

        User saved = new User();
        saved.setEmail("admin@example.com");
        saved.setRole("ADMIN");
        saved.setPassword("hashed");

        when(userDao.findByEmail("admin@example.com")).thenReturn(null).thenReturn(saved);
        when(passwordEncoder.encode("adminpass")).thenReturn("hashed");

        User result = userService.register(dto);

        verify(userDao).save(any(User.class));
        assertThat(result.getRole()).isEqualTo("ADMIN");
    }

    @Test
    @DisplayName("register – duplicate email → UserAlreadyExistsException is thrown, save never called")
    void register_duplicateEmail_throwsUserAlreadyExistsException() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("existing@example.com");
        dto.setPassword("secret");
        dto.setRole("USER");

        User existing = new User();
        existing.setEmail("existing@example.com");

        when(userDao.findByEmail("existing@example.com")).thenReturn(existing);

        assertThatThrownBy(() -> userService.register(dto))
                .isInstanceOf(UserAlreadyExistsException.class)
                .hasMessageContaining("existing@example.com");

        verify(userDao, never()).save(any());
    }

    @Test
    @DisplayName("register – password is stored encoded, not in plain text")
    void register_passwordIsEncoded() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("bob@example.com");
        dto.setPassword("myPlainPassword");
        dto.setRole("USER");

        User saved = new User();
        saved.setEmail("bob@example.com");
        saved.setPassword("encodedHash");
        saved.setRole("USER");

        when(userDao.findByEmail("bob@example.com")).thenReturn(null).thenReturn(saved);
        when(passwordEncoder.encode("myPlainPassword")).thenReturn("encodedHash");

        userService.register(dto);

        // Verify the encoded password was passed to save, not the plain one
        verify(passwordEncoder).encode("myPlainPassword");
        verify(userDao).save(argThat(u -> "encodedHash".equals(u.getPassword())));
    }

    // ── authenticate() ────────────────────────────────────────────────────────

    @Test
    @DisplayName("authenticate – correct credentials → user is returned")
    void authenticate_validCredentials_returnsUser() {
        LoginDTO dto = new LoginDTO();
        dto.setEmail("alice@example.com");
        dto.setPassword("secret");

        User user = new User();
        user.setEmail("alice@example.com");
        user.setPassword("hashed");
        user.setRole("USER");

        when(userDao.findByEmail("alice@example.com")).thenReturn(user);
        when(passwordEncoder.matches("secret", "hashed")).thenReturn(true);

        User result = userService.authenticate(dto);

        assertThat(result).isNotNull().isSameAs(user);
    }

    @Test
    @DisplayName("authenticate – unknown email → null, password check skipped")
    void authenticate_unknownEmail_returnsNull() {
        LoginDTO dto = new LoginDTO();
        dto.setEmail("ghost@example.com");
        dto.setPassword("secret");

        when(userDao.findByEmail("ghost@example.com")).thenReturn(null);

        User result = userService.authenticate(dto);

        assertThat(result).isNull();
        verify(passwordEncoder, never()).matches(anyString(), anyString());
    }

    @Test
    @DisplayName("authenticate – wrong password → null")
    void authenticate_wrongPassword_returnsNull() {
        LoginDTO dto = new LoginDTO();
        dto.setEmail("alice@example.com");
        dto.setPassword("wrong");

        User user = new User();
        user.setEmail("alice@example.com");
        user.setPassword("hashed");

        when(userDao.findByEmail("alice@example.com")).thenReturn(user);
        when(passwordEncoder.matches("wrong", "hashed")).thenReturn(false);

        User result = userService.authenticate(dto);

        assertThat(result).isNull();
    }

    @Test
    @DisplayName("authenticate – admin with valid credentials → admin user returned")
    void authenticate_adminValidCredentials_returnsAdminUser() {
        LoginDTO dto = new LoginDTO();
        dto.setEmail("admin@example.com");
        dto.setPassword("adminpass");

        User admin = new User();
        admin.setEmail("admin@example.com");
        admin.setPassword("hashedAdmin");
        admin.setRole("ADMIN");

        when(userDao.findByEmail("admin@example.com")).thenReturn(admin);
        when(passwordEncoder.matches("adminpass", "hashedAdmin")).thenReturn(true);

        User result = userService.authenticate(dto);

        assertThat(result).isNotNull();
        assertThat(result.getRole()).isEqualTo("ADMIN");
    }
}
