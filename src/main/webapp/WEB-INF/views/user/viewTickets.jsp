<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Tickets - Flight Reservation System</title>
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
    
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/user/myBookings">My Bookings</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">
                        Booking #${booking.bookingId} Tickets
                    </li>
                </ol>
            </nav>
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2><i class="bi bi-ticket-detailed text-primary"></i> Flight Tickets</h2>
                    <p class="text-muted mb-0">Booking #${booking.bookingId} - 
                        ${booking.journeyDate}
                    </p>
                </div>
                <div>
                    <button onclick="window.print()" class="btn btn-outline-secondary">
                        <i class="bi bi-printer"></i> Print Tickets
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Flight Information -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-info text-white">
                    <h5 class="mb-0">
                        <i class="bi bi-airplane-engines"></i> Flight Details
                    </h5>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-3 mb-3">
                            <div class="text-center p-3 bg-light rounded">
                                <h6 class="mb-1">From</h6>
                                <h4 class="text-primary mb-1">${flight.source}</h4>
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
                        <div class="col-md-3 mb-3">
                            <div class="text-center p-3 bg-light rounded">
                                <h6 class="mb-1">To</h6>
                                <h4 class="text-success mb-1">${flight.destination}</h4>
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
                        <div class="col-md-3 mb-3">
                            <div class="text-center p-3 bg-light rounded">
                                <h6 class="mb-1">Flight</h6>
                                <h4 class="text-dark mb-1">${flight.flightNumber}</h4>
                                <small class="text-muted">Journey Date</small>
                            </div>
                        </div>
                        <div class="col-md-3 mb-3">
                            <div class="text-center p-3 bg-light rounded">
                                <h6 class="mb-1">Status</h6>
                                <span class="badge bg-success fs-6">${booking.status}</span>
                                <br><small class="text-muted">Booking Status</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Tickets -->
    <div class="row">
        <div class="col-12">
            <c:choose>
                <c:when test="${empty tickets}">
                    <!-- No Tickets -->
                    <div class="text-center py-5">
                        <i class="bi bi-ticket-x text-muted" style="font-size: 4rem;"></i>
                        <h4 class="mt-3 text-muted">No Tickets Generated</h4>
                        <p class="text-muted">
                            Tickets for this booking are not yet available or 
                            passenger details were not provided during booking.
                        </p>
                        <a href="${pageContext.request.contextPath}/user/myBookings" class="btn btn-primary">
                            <i class="bi bi-arrow-left"></i> Back to My Bookings
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <!-- Tickets Grid -->
                    <c:forEach var="ticket" items="${tickets}" varStatus="status">
                        <div class="card mb-4 shadow-sm border-primary">
                            <div class="card-header bg-gradient" 
                                 style="background: linear-gradient(45deg, #007bff, #0056b3);">
                                <div class="row text-white">
                                    <div class="col-md-6">
                                        <h6 class="mb-0">
                                            <i class="bi bi-ticket-perforated"></i> 
                                            Flight Ticket #${status.index + 1}
                                        </h6>
                                    </div>
                                    <div class="col-md-6 text-md-end">
                                        <strong>PNR: ${ticket.pnrNo}</strong>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="card-body p-0">
                                <div class="ticket-layout">
                                    <!-- Main Ticket Content -->
                                    <div class="row g-0">
                                        <!-- Left Section - Passenger Details -->
                                        <div class="col-md-4 bg-light p-4 border-end border-dashed">
                                            <div class="text-center mb-3">
                                                <div class="bg-primary text-white rounded-circle d-inline-flex align-items-center justify-content-center" 
                                                     style="width: 60px; height: 60px;">
                                                    <i class="bi bi-person-fill fs-3"></i>
                                                </div>
                                            </div>
                                            
                                            <div class="text-center">
                                                <h5 class="mb-1 text-primary">${ticket.passengerName}</h5>
                                                <p class="mb-1">
                                                    <span class="badge bg-info">${ticket.gender}</span>
                                                    <span class="badge bg-secondary">${ticket.age} years</span>
                                                </p>
                                                
                                                <div class="mt-3">
                                                    <strong>Seat Number</strong><br>
                                                    <span class="fs-4 text-primary fw-bold">
                                                        <c:choose>
                                                            <c:when test="${not empty ticket.seatNo}">
                                                                ${ticket.seatNo}
                                                            </c:when>
                                                            <c:otherwise>
                                                                TBA
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Right Section - Flight Details -->
                                        <div class="col-md-8 p-4">
                                            <div class="row">
                                                <div class="col-6">
                                                    <label class="small text-muted">From</label>
                                                    <h4 class="text-primary mb-2">${flight.source}</h4>
                                                    <p class="mb-0">
                                                        <i class="bi bi-clock"></i> 
                                                        <c:choose>
                                                            <c:when test="${fn:contains(flight.departureTime, ' ')}">
                                                                ${fn:substringAfter(flight.departureTime, ' ')}
                                                            </c:when>
                                                            <c:otherwise>
                                                                ${flight.departureTime}
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </p>
                                                </div>
                                                <div class="col-6">
                                                    <label class="small text-muted">To</label>
                                                    <h4 class="text-success mb-2">${flight.destination}</h4>
                                                    <p class="mb-0">
                                                        <i class="bi bi-clock"></i> 
                                                        <c:choose>
                                                            <c:when test="${fn:contains(flight.arrivalTime, ' ')}">
                                                                ${fn:substringAfter(flight.arrivalTime, ' ')}
                                                            </c:when>
                                                            <c:otherwise>
                                                                ${flight.arrivalTime}
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </p>
                                                </div>
                                            </div>
                                            
                                            <hr class="my-3">
                                            
                                            <div class="row">
                                                <div class="col-6">
                                                    <label class="small text-muted">Flight Number</label>
                                                    <p class="mb-2 fw-bold">${flight.flightNumber}</p>
                                                </div>
                                                <div class="col-6">
                                                    <label class="small text-muted">Journey Date</label>
                                                    <p class="mb-2 fw-bold">
                                                        ${ticket.journeyDate}
                                                    </p>
                                                </div>
                                            </div>
                                            
                                            <div class="row">
                                                <div class="col-6">
                                                    <label class="small text-muted">PNR Number</label>
                                                    <p class="mb-2">
                                                        <span class="badge bg-dark fs-6">${ticket.pnrNo}</span>
                                                    </p>
                                                </div>
                                                <div class="col-6">
                                                    <label class="small text-muted">Status</label>
                                                    <p class="mb-2">
                                                        <span class="badge bg-success">
                                                            <i class="bi bi-check-circle"></i> ${ticket.status}
                                                        </span>
                                                    </p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <!-- Bottom Section - Important Info -->
                                    <div class="bg-light p-3 border-top">
                                        <div class="row text-center">
                                            <div class="col-md-3">
                                                <small><i class="bi bi-info-circle text-primary"></i> 
                                                    Arrive 2 hours early</small>
                                            </div>
                                            <div class="col-md-3">
                                                <small><i class="bi bi-card-text text-warning"></i> 
                                                    Valid ID required</small>
                                            </div>
                                            <div class="col-md-3">
                                                <small><i class="bi bi-luggage text-info"></i> 
                                                    Check baggage limits</small>
                                            </div>
                                            <div class="col-md-3">
                                                <small><i class="bi bi-telephone text-success"></i> 
                                                    24/7 Support available</small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    
                    <!-- Action Buttons -->
                    <div class="text-center mb-4">
                        <a href="${pageContext.request.contextPath}/user/myBookings" 
                           class="btn btn-outline-primary me-2">
                            <i class="bi bi-arrow-left"></i> Back to My Bookings
                        </a>
                        <a href="${pageContext.request.contextPath}/user/dashboard" 
                           class="btn btn-primary">
                            <i class="bi bi-speedometer2"></i> Dashboard
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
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

<style>
.border-dashed {
    border-style: dashed !important;
}

.ticket-layout {
    background: linear-gradient(to right, #f8f9fa 0%, #f8f9fa 33%, transparent 33%, transparent 67%, #f8f9fa 67%, #f8f9fa 100%);
}

@media print {
    .navbar, footer, .btn, .breadcrumb {
        display: none !important;
    }
    
    .container {
        max-width: 100% !important;
    }
    
    body {
        background-color: white !important;
    }
    
    .card {
        break-inside: avoid;
        page-break-inside: avoid;
        margin-bottom: 20px;
    }
    
    .ticket-layout {
        background: white !important;
    }
}
</style>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>