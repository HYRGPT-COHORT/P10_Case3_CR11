# Flight Reservation System

A comprehensive web-based flight reservation system built with Spring MVC, JSP, and MySQL. This system provides both admin and user interfaces for managing flights and bookings.

## Features

### Admin Features
- **Flight Management**: Add, view, and manage flight schedules
- **Dashboard**: Overview of upcoming and completed journeys with analytics
- **Journey Status**: Track passenger counts, bookings, and revenue for each flight

### User Features
- **Flight Search**: Search for flights by source, destination, and date
- **Booking Management**: Create, view, and cancel flight bookings
- **Ticket Generation**: Generate and view detailed flight tickets
- **User Dashboard**: Centralized access to all user operations
- **Booking History**: View complete booking history with status tracking

### Technical Features
- **Global Exception Handling**: Comprehensive error handling with user-friendly messages
- **Input Validation**: Form validation using Spring Validation framework
- **Session Management**: Secure user session handling
- **Responsive UI**: Bootstrap-based responsive design
- **Database Integration**: Spring JDBC for database operations

## Technology Stack

- **Backend**: Spring MVC, Spring JDBC
- **Frontend**: JSP, Bootstrap 5.3.3, Bootstrap Icons
- **Database**: MySQL
- **Build Tool**: Maven
- **Server**: Apache Tomcat

## Prerequisites

- Java 8 or higher
- Apache Tomcat 9.0+
- MySQL 8.0+
- Maven 3.6+

## Project Setup

### 1. Clone Repository
```bash
git clone <repository-url>
cd flight-reservation-system
```

### 2. Build Project
```bash
mvn clean compile
mvn package
```

### 3. Deploy to Tomcat
- Copy generated WAR file from `target/` to Tomcat's `webapps/` directory
- Start Tomcat server
- Access application at `http://localhost:8080/FlightReservationSystem`

## Application Configuration

### Key Configuration Files

1. **Web Configuration** (`web.xml`)
   - Servlet mappings
   - Context parameters
   - Filters

2. **Spring Configuration** (`AppConfig.java`)
   - Component scanning
   - View resolver
   - Data source configuration

3. **Database Configuration** (`DatabaseConfig.java`)
   - JDBC template configuration
   - Transaction management

4. **Queries Configuration** (`queries.properties`)
   - SQL queries for CRUD operations
   - Parameterized queries for security

## Usage Guide

### Admin Access
1. Navigate to `/auth/login`
2. Login with admin credentials
3. Access admin dashboard for flight management

### User Registration & Booking
1. Register new account at `/auth/signup`
2. Login and access user dashboard
3. Search flights on home page
4. Book flights and manage bookings

### Booking Flow
1. **Search Flights**: Enter source, destination, and journey date
2. **Select Flight**: Choose from available flights
3. **Passenger Details**: Enter passenger information
4. **Confirmation**: Review and confirm booking
5. **Tickets**: View and print tickets

## API Endpoints

### Authentication
- `GET /auth/login` - Login page
- `POST /auth/login` - Process login
- `GET /auth/signup` - Registration page
- `POST /auth/signup` - Process registration
- `GET /auth/logout` - Logout

### User Operations
- `GET /user/dashboard` - User dashboard
- `GET /user/myBookings` - Booking history
- `GET /user/viewTickets/{bookingId}` - View tickets
- `POST /user/completeBooking` - Create booking
- `POST /user/cancelBooking/{bookingId}` - Cancel booking

### Admin Operations
- `GET /admin/dashboard` - Admin dashboard
- `GET /admin/addFlight` - Add flight form
- `POST /admin/addFlight` - Process flight creation
- `GET /admin/viewFlights` - View all flights

## Development Notes

### Exception Handling
- `BookingException`: Seat availability, passenger limits
- `DuplicateFlightException`: Flight number conflicts
- `UserAlreadyExistsException`: Email registration conflicts
- Global exception handler provides user-friendly error pages

### Security Features
- Password hashing using BCrypt
- Session-based authentication
- CSRF protection
- Input validation and sanitization
- SQL injection prevention with parameterized queries

### Testing
Run unit tests:
```bash
mvn test
```

## Troubleshooting

### Common Issues

1. **Database Connection Issues**
   - Verify MySQL is running
   - Check connection parameters in `application.properties`
   - Ensure database and tables exist

2. **Build Failures**
   - Ensure Java 8+ is installed
   - Verify Maven is properly configured
   - Check for missing dependencies

3. **Deployment Issues**
   - Verify Tomcat is running
   - Check WAR file is properly deployed
   - Review Tomcat logs for errors

4. **Runtime Errors**
   - Check application logs
   - Verify database schema matches entity models
   - Ensure all required configuration is present

## Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/new-feature`)
3. Commit changes (`git commit -am 'Add new feature'`)
4. Push to branch (`git push origin feature/new-feature`)
5. Create Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Check the troubleshooting section
- Review application logs
- Contact development team

---

**Flight Reservation System** - Built with Spring MVC & Bootstrap