package com.deloitte.flightreservation.controller;

import com.deloitte.flightreservation.dto.LoginDTO;
import com.deloitte.flightreservation.dto.UserRegistrationDTO;
import com.deloitte.flightreservation.exception.UserAlreadyExistsException;
import com.deloitte.flightreservation.model.User;
import com.deloitte.flightreservation.service.UserService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpSession;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.*;

/**
 * Unit tests for {@link AuthController} – covers the Login and Sign-Up screens.
 *
 * No Spring context is loaded; UserService and HttpSession are fully mocked so
 * tests are fast and hermetic.
 */
class AuthControllerTest {

    @Mock
    private UserService userService;

    @Mock
    private HttpSession session;

    @InjectMocks
    private AuthController authController;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    // ── GET /auth/login ───────────────────────────────────────────────────────

    @Test
    @DisplayName("GET /auth/login → returns 'login' view with empty LoginDTO")
    void loginPage_returnsLoginViewWithEmptyDTO() {
        ModelAndView mav = authController.loginPage();

        assertThat(mav.getViewName()).isEqualTo("login");
        assertThat(mav.getModel()).containsKey("loginDTO");
        assertThat(mav.getModel().get("loginDTO")).isInstanceOf(LoginDTO.class);
        verifyNoInteractions(userService);
    }

    // ── POST /auth/login ──────────────────────────────────────────────────────

    @Test
    @DisplayName("POST /auth/login – invalid credentials → 'login' view with error, session untouched")
    void doLogin_invalidCredentials_returnsLoginViewWithError() {
        LoginDTO dto = new LoginDTO();
        dto.setEmail("bad@example.com");
        dto.setPassword("wrong");

        when(userService.authenticate(dto)).thenReturn(null);

        ModelAndView mav = authController.doLogin(dto, session);

        assertThat(mav.getViewName()).isEqualTo("login");
        assertThat(mav.getModel()).containsKey("error");
        assertThat(mav.getModel().get("loginDTO")).isSameAs(dto);
        verify(session, never()).setAttribute(anyString(), any());
    }

    @Test
    @DisplayName("POST /auth/login – valid USER credentials → redirect to user dashboard")
    void doLogin_validUserCredentials_redirectsToUserDashboard() {
        LoginDTO dto = new LoginDTO();
        dto.setEmail("user@example.com");
        dto.setPassword("pass");

        User user = new User();
        user.setEmail("user@example.com");
        user.setRole("USER");

        when(userService.authenticate(dto)).thenReturn(user);

        ModelAndView mav = authController.doLogin(dto, session);

        assertThat(mav.getViewName()).isEqualTo("redirect:/user/dashboard");
        verify(session).setAttribute("loggedInUser", user);
        // email attribute must NOT be set for plain users
        verify(session, never()).setAttribute(eq("email"), any());
    }

    @Test
    @DisplayName("POST /auth/login – valid ADMIN credentials → redirect to admin dashboard, email stored")
    void doLogin_validAdminCredentials_redirectsToAdminDashboard() {
        LoginDTO dto = new LoginDTO();
        dto.setEmail("admin@example.com");
        dto.setPassword("pass");

        User admin = new User();
        admin.setEmail("admin@example.com");
        admin.setRole("ADMIN");

        when(userService.authenticate(dto)).thenReturn(admin);

        ModelAndView mav = authController.doLogin(dto, session);

        assertThat(mav.getViewName()).isEqualTo("redirect:/admin/dashboard");
        verify(session).setAttribute("loggedInUser", admin);
        verify(session).setAttribute("email", "admin@example.com");
    }

    @Test
    @DisplayName("POST /auth/login – role check is case-insensitive ('admin' lowercase → admin dashboard)")
    void doLogin_lowercaseAdminRole_redirectsToAdminDashboard() {
        LoginDTO dto = new LoginDTO();
        dto.setEmail("admin2@example.com");
        dto.setPassword("pass");

        User admin = new User();
        admin.setEmail("admin2@example.com");
        admin.setRole("admin");   // lowercase variant

        when(userService.authenticate(dto)).thenReturn(admin);

        ModelAndView mav = authController.doLogin(dto, session);

        assertThat(mav.getViewName()).isEqualTo("redirect:/admin/dashboard");
    }

    // ── GET /auth/signup ──────────────────────────────────────────────────────

    @Test
    @DisplayName("GET /auth/signup → returns 'signup' view with empty UserRegistrationDTO")
    void signupPage_returnsSignupViewWithEmptyDTO() {
        ModelAndView mav = authController.signupPage();

        assertThat(mav.getViewName()).isEqualTo("signup");
        assertThat(mav.getModel()).containsKey("userRegistrationDTO");
        assertThat(mav.getModel().get("userRegistrationDTO")).isInstanceOf(UserRegistrationDTO.class);
        verifyNoInteractions(userService);
    }

    // ── POST /auth/signup ─────────────────────────────────────────────────────

    @Test
    @DisplayName("POST /auth/signup – null role → 'signup' view with error, service never called")
    void doSignup_nullRole_returnsSignupViewWithError() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("alice@example.com");
        dto.setPassword("secret");
        dto.setRole(null);

        ModelAndView mav = authController.doSignup(dto, session);

        assertThat(mav.getViewName()).isEqualTo("signup");
        assertThat(mav.getModel()).containsKey("error");
        verifyNoInteractions(userService);
    }

    @Test
    @DisplayName("POST /auth/signup – empty role → 'signup' view with error, service never called")
    void doSignup_emptyRole_returnsSignupViewWithError() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("alice@example.com");
        dto.setPassword("secret");
        dto.setRole("");

        ModelAndView mav = authController.doSignup(dto, session);

        assertThat(mav.getViewName()).isEqualTo("signup");
        assertThat(mav.getModel()).containsKey("error");
        verifyNoInteractions(userService);
    }

    @Test
    @DisplayName("POST /auth/signup – invalid role ('SUPERUSER') → 'signup' view with error")
    void doSignup_invalidRole_returnsSignupViewWithError() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("alice@example.com");
        dto.setPassword("secret");
        dto.setRole("SUPERUSER");

        ModelAndView mav = authController.doSignup(dto, session);

        assertThat(mav.getViewName()).isEqualTo("signup");
        assertThat(mav.getModel()).containsKey("error");
        verifyNoInteractions(userService);
    }

    @Test
    @DisplayName("POST /auth/signup – duplicate email → 'signup' view with exception message as error")
    void doSignup_duplicateEmail_returnsSignupViewWithError() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("dup@example.com");
        dto.setPassword("secret");
        dto.setRole("USER");

        when(userService.register(dto))
                .thenThrow(new UserAlreadyExistsException("Email already registered: dup@example.com"));

        ModelAndView mav = authController.doSignup(dto, session);

        assertThat(mav.getViewName()).isEqualTo("signup");
        assertThat(mav.getModel()).containsKey("error");
        assertThat(mav.getModel().get("error").toString()).contains("dup@example.com");
    }

    @Test
    @DisplayName("POST /auth/signup – valid USER registration → redirect to login")
    void doSignup_validUserRole_redirectsToLogin() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("alice@example.com");
        dto.setPassword("secret");
        dto.setRole("USER");

        User user = new User();
        user.setEmail("alice@example.com");
        user.setRole("USER");

        when(userService.register(dto)).thenReturn(user);

        ModelAndView mav = authController.doSignup(dto, session);

        assertThat(mav.getViewName()).isEqualTo("redirect:/auth/login");
        verify(session, never()).setAttribute(eq("email"), any());
    }

    @Test
    @DisplayName("POST /auth/signup – valid ADMIN registration → redirect to admin dashboard, email stored")
    void doSignup_validAdminRole_redirectsToAdminDashboard() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("admin@example.com");
        dto.setPassword("secret");
        dto.setRole("ADMIN");

        User admin = new User();
        admin.setEmail("admin@example.com");
        admin.setRole("ADMIN");

        when(userService.register(dto)).thenReturn(admin);

        ModelAndView mav = authController.doSignup(dto, session);

        assertThat(mav.getViewName()).isEqualTo("redirect:/admin/dashboard");
        verify(session).setAttribute("email", "admin@example.com");
    }

    @Test
    @DisplayName("POST /auth/signup – role matching is case-insensitive ('user' lowercase → login redirect)")
    void doSignup_lowercaseUserRole_redirectsToLogin() {
        UserRegistrationDTO dto = new UserRegistrationDTO();
        dto.setEmail("bob@example.com");
        dto.setPassword("secret");
        dto.setRole("user");

        User user = new User();
        user.setEmail("bob@example.com");
        user.setRole("user");

        when(userService.register(dto)).thenReturn(user);

        ModelAndView mav = authController.doSignup(dto, session);

        assertThat(mav.getViewName()).isEqualTo("redirect:/auth/login");
    }

    // ── GET /auth/logout ──────────────────────────────────────────────────────

    @Test
    @DisplayName("GET /auth/logout – active session → session invalidated, redirect to home")
    void logout_activeSession_invalidatesAndRedirects() {
        ModelAndView mav = authController.logout(session);

        verify(session).invalidate();
        assertThat(mav.getViewName()).isEqualTo("redirect:/home");
    }

    @Test
    @DisplayName("GET /auth/logout – null session → no NPE, redirect to home")
    void logout_nullSession_redirectsToHome() {
        ModelAndView mav = authController.logout(null);

        assertThat(mav.getViewName()).isEqualTo("redirect:/home");
    }
}
