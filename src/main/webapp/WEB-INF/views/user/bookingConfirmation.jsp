<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Confirmation - Flight Reservation System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">
            <i class="bi bi-airplane"></i> Flight Reservation
        </a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/dashboard">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/searchFlights">
                        <i class="bi bi-search"></i> Search Flights
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/myBookings">
                        <i class="bi bi-book"></i> My Bookings
                    </a>
                </li>
            </ul>
            <ul class="navbar-nav">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" 
                       data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="bi bi-person-circle"></i> ${user.email}
                    </a>
                    <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/dashboard">
                            <i class="bi bi-speedometer2"></i> Dashboard</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/myBookings">
                            <i class="bi bi-book"></i> My Bookings</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/auth/logout">
                            <i class="bi bi-box-arrow-right"></i> Logout</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4 flex-grow-1">
    
    <!-- Success Banner -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="alert alert-success shadow-sm" role="alert">
                <div class="row align-items-center">
                    <div class="col-md-1 text-center">
                        <i class="bi bi-check-circle-fill" style="font-size: 3rem;"></i>
                    </div>
                    <div class="col-md-11">
                        <h4 class="alert-heading mb-1">Booking Confirmed!</h4>
                        <p class="mb-0">
                            Your flight has been successfully booked. 
                            Booking confirmation details are shown below.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Booking Details -->
    <div class="row">
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">
                        <i class="bi bi-airplane"></i> Booking Details
                    </h5>
                </div>
                <div class="card-body">
                    <div class="row mb-3">
                        <div class="col-sm-3">
                            <strong>Booking ID:</strong>
                        </div>
                        <div class="col-sm-9">
                            <span class="badge bg-primary fs-6">#${booking.bookingId}</span>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-sm-3">
                            <strong>Status:</strong>
                        </div>
                        <div class="col-sm-9">
                            <span class="badge bg-success">
                                <i class="bi bi-check-circle"></i> ${booking.status}
                            </span>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-sm-3">
                            <strong>Booking Date:</strong>
                        </div>
                        <div class="col-sm-9">
                            ${booking.bookingDate}
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-sm-3">
                            <strong>Journey Date:</strong>
                        </div>
                        <div class="col-sm-9">
                            ${booking.journeyDate}
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-sm-3">
                            <strong>Passengers:</strong>
                        </div>
                        <div class="col-sm-9">
                            ${booking.seats} passenger(s)
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-sm-3">
                            <strong>Total Amount:</strong>
                        </div>
                        <div class="col-sm-9">
                            <h5 class="text-primary mb-0">
                                $<fmt:formatNumber value="${booking.totalPrice}" pattern="#,##0.00"/>
                            </h5>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Flight Details Card -->
            <div class="card shadow-sm mt-3">
                <div class="card-header bg-info text-white">
                    <h5 class="mb-0">
                        <i class="bi bi-airplane-engines"></i> Flight Information
                    </h5>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <div class="text-center p-3 bg-light rounded">
                                <h6 class="mb-1">From</h6>
                                <h4 class="text-primary mb-0">${flight.source}</h4>
                                <small class="text-muted">
                                    <c:choose>
                                        <c:when test="${fn:contains(flight.departureTime, ' ')}">
                                            ${fn:substringAfter(flight.departureTime, ' ')}
                                        </c:when>
                                        <c:otherwise>
                                            ${flight.departureTime}
                                        </c:otherwise>
                                    </c:choose>
                                </small>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="text-center p-3 bg-light rounded">
                                <h6 class="mb-1">To</h6>
                                <h4 class="text-success mb-0">${flight.destination}</h4>
                                <small class="text-muted">
                                    <c:choose>
                                        <c:when test="${fn:contains(flight.arrivalTime, ' ')}">
                                            ${fn:substringAfter(flight.arrivalTime, ' ')}
                                        </c:when>
                                        <c:otherwise>
                                            ${flight.arrivalTime}
                                        </c:otherwise>
                                    </c:choose>
                                </small>
                            </div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-sm-6">
                            <p class="mb-1"><strong>Flight Number:</strong> ${flight.flightNumber}</p>
                            <p class="mb-1"><strong>Price per Seat:</strong> $<fmt:formatNumber value="${flight.pricePerSeat}" pattern="#,##0.00"/></p>
                        </div>
                        <div class="col-sm-6">
                            <p class="mb-1"><strong>Aircraft Capacity:</strong> ${flight.capacity} seats</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Passenger Details (if tickets exist) -->
            <c:if test="${not empty tickets}">
                <div class="card shadow-sm mt-3">
                    <div class="card-header bg-warning text-dark">
                        <h5 class="mb-0">
                            <i class="bi bi-people"></i> Passenger Details
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead class="table-light">
                                    <tr>
                                        <th>PNR</th>
                                        <th>Passenger Name</th>
                                        <th>Age</th>
                                        <th>Gender</th>
                                        <th>Seat</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="ticket" items="${tickets}">
                                        <tr>
                                            <td><span class="badge bg-secondary">${ticket.pnrNo}</span></td>
                                            <td>${ticket.passengerName}</td>
                                            <td>${ticket.age}</td>
                                            <td>${ticket.gender}</td>
                                            <td>${ticket.seatNo}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </c:if>

        </div>
        
        <!-- Action Panel -->
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-light">
                    <h6 class="mb-0">
                        <i class="bi bi-gear"></i> Next Steps
                    </h6>
                </div>
                <div class="card-body">
                    <div class="d-grid gap-2">
                        <a href="${pageContext.request.contextPath}/user/dashboard" 
                           class="btn btn-primary">
                            <i class="bi bi-speedometer2"></i> Go to Dashboard
                        </a>
                        
                        <a href="${pageContext.request.contextPath}/user/myBookings" 
                           class="btn btn-outline-success">
                            <i class="bi bi-book"></i> View All Bookings
                        </a>
                        
                        <c:if test="${not empty tickets}">
                            <a href="${pageContext.request.contextPath}/user/viewTickets/${booking.bookingId}" 
                               class="btn btn-outline-info">
                                <i class="bi bi-ticket-detailed"></i> View Tickets
                            </a>
                        </c:if>
                        
                        <button onclick="window.print()" class="btn btn-outline-secondary">
                            <i class="bi bi-printer"></i> Print Confirmation
                        </button>
                    </div>
                </div>
            </div>
            
            <div class="card shadow-sm mt-3">
                <div class="card-header bg-light">
                    <h6 class="mb-0">
                        <i class="bi bi-info-circle"></i> Important Information
                    </h6>
                </div>
                <div class="card-body">
                    <ul class="list-unstyled small mb-0">
                        <li class="mb-2">
                            <i class="bi bi-check text-success"></i> 
                            Please arrive at the airport 2 hours before departure
                        </li>
                        <li class="mb-2">
                            <i class="bi bi-check text-success"></i> 
                            Carry a valid photo ID for verification
                        </li>
                        <li class="mb-2">
                            <i class="bi bi-check text-success"></i> 
                            Check baggage restrictions before travel
                        </li>
                        <li class="mb-0">
                            <i class="bi bi-check text-success"></i> 
                            Save this confirmation for your records
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

</div>

<!-- Footer -->
<footer class="bg-dark text-light py-3">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h6>Flight Reservation System</h6>
            </div>
            <div class="col-md-6 text-md-end">
                <p class="small text-white mb-0">&copy; 2026 Flight Reservation. All rights reserved.</p>
            </div>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<style>
@media print {
    .navbar, footer, .btn, .card-header {
        display: none !important;
    }
    .container {
        max-width: 100% !important;
    }
    body {
        background-color: white !important;
    }
}
</style>

</body>
</html>