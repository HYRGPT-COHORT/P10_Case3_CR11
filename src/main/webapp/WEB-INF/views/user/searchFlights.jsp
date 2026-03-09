<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:useBean id="todayDate" class="java.util.Date" scope="request"/>
<fmt:formatDate value="${todayDate}" pattern="yyyy-MM-dd" var="today"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Flights - Flight Reservation System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/user/dashboard">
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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/user/searchFlights">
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
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2><i class="bi bi-search text-primary"></i> Search Flights</h2>
                    <p class="text-muted mb-0">Find and book your perfect flight</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Search Form -->
    <div class="row justify-content-center mb-4">
        <div class="col-lg-6">
            <div class="card shadow">
                <div class="card-header bg-primary text-white text-center">
                    <h4 class="mb-0"><i class="bi bi-search"></i> Search Flights</h4>
                </div>
                <div class="card-body p-4">
                    <form:form method="post" modelAttribute="flightSearchDTO" action="${pageContext.request.contextPath}/user/searchFlights">
                        <div class="mb-3">
                            <form:label path="source" class="form-label fw-bold">
                                <i class="bi bi-geo-alt"></i> From (Source)
                            </form:label>
                            <form:input path="source" class="form-control form-control-lg" placeholder="Enter departure city"/>
                        </div>
                        
                        <div class="mb-3">
                            <form:label path="destination" class="form-label fw-bold">
                                <i class="bi bi-geo-alt-fill"></i> To (Destination)  
                            </form:label>
                            <form:input path="destination" class="form-control form-control-lg" placeholder="Enter destination city"/>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                <i class="bi bi-calendar-event"></i> Journey Date
                            </label>
                            <input type="date" name="journeyDate" class="form-control form-control-lg" 
                                   value="${not empty param.journeyDate ? param.journeyDate : today}" min="${today}"/>
                        </div>
                        
                        <c:if test="${not empty searchError}">
                            <div class="alert alert-warning py-2">
                                <i class="bi bi-exclamation-triangle"></i> ${searchError}
                            </div>
                        </c:if>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-primary btn-lg">
                                <i class="bi bi-search"></i> Search Flights
                            </button>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>

    <!-- Search Results -->
    <c:if test="${searchPerformed}">
        <div class="row">
            <div class="col-12">
                <div class="card shadow">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0">
                            <i class="bi bi-airplane"></i> Search Results 
                            (${fn:length(flights)} flight${fn:length(flights) != 1 ? 's' : ''} found)
                        </h5>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${empty flights}">
                                <div class="text-center py-4">
                                    <i class="bi bi-exclamation-circle text-warning" style="font-size: 3rem;"></i>
                                    <h4 class="mt-3 text-muted">No Flights Found</h4>
                                    <p class="text-muted">No flights available for the selected route. Please try different cities.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="row">
                                    <c:forEach var="flight" items="${flights}">
                                        <div class="col-lg-6 mb-4">
                                            <div class="card h-100 border-primary flight-card">
                                                <div class="card-header bg-light">
                                                    <div class="row align-items-center">
                                                        <div class="col-8">
                                                            <h6 class="mb-0 fw-bold">Flight ${flight.flightNumber}</h6>
                                                        </div>
                                                        <div class="col-4 text-end">
                                                            <span class="badge bg-primary fs-6">$${flight.pricePerSeat}</span>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="card-body">
                                                    <div class="row mb-3">
                                                        <div class="col-6">
                                                            <small class="text-muted">From</small><br>
                                                            <strong class="text-uppercase">${flight.source}</strong><br>
                                                            <small class="text-muted">${flight.departureTime}</small>
                                                        </div>
                                                        <div class="col-6">
                                                            <small class="text-muted">To</small><br>
                                                            <strong class="text-uppercase">${flight.destination}</strong><br>
                                                            <small class="text-muted">${flight.arrivalTime}</small>
                                                        </div>
                                                    </div>
                                                    
                                                    <div class="row mb-3">
                                                        <div class="col-6">
                                                            <small class="text-muted">Price per Seat</small><br>
                                                            <strong class="text-success">$${flight.pricePerSeat}</strong>
                                                        </div>
                                                        <div class="col-6">
                                                            <small class="text-muted">Passengers</small><br>
                                                            <select class="form-select form-select-sm" id="passengers_${flight.flightId}">
                                                                <option value="1" selected>1 Passenger</option>
                                                                <option value="2">2 Passengers</option>
                                                                <option value="3">3 Passengers</option>
                                                                <option value="4">4 Passengers</option>
                                                                <option value="5">5 Passengers</option>
                                                                <option value="6">6 Passengers</option>
                                                            </select>
                                                        </div>
                                                    </div>
                                                    
                                                    <div class="d-grid">
                                                        <button type="button" class="btn btn-success btn-lg" 
                                                                onclick="bookFlight('${flight.flightId}', '${flight.flightNumber}')">
                                                            <i class="bi bi-credit-card"></i> Book Now
                                                        </button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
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
<script>
function bookFlight(flightId, flightNumber) {
    // Get journey date from the form
    const journeyDate = document.querySelector('input[name="journeyDate"]')?.value || '2026-03-08';
    
    // Get selected passenger count for this specific flight
    const passengerSelect = document.getElementById('passengers_' + flightId);
    const seats = passengerSelect ? passengerSelect.value : 1;
    
    // Redirect to booking form with parameters
    const url = '${pageContext.request.contextPath}/user/bookFlight?flightId=' + flightId + 
               '&journeyDate=' + journeyDate + '&seats=' + seats;
    
    console.log('Booking flight:', flightNumber, 'ID:', flightId, 'Date:', journeyDate, 'Seats:', seats);
    console.log('Redirecting to:', url);
    
    window.location.href = url;
}

// Handle form validation
document.querySelector('form').addEventListener('submit', function(e) {
    const source = document.querySelector('input[name="source"]').value.trim();
    const destination = document.querySelector('input[name="destination"]').value.trim();
    
    if (!source && !destination) {
        e.preventDefault();
        alert('Please enter at least source or destination to search for flights.');
        return false;
    }
});

// Flight card hover effects
document.addEventListener('DOMContentLoaded', function() {
    const style = document.createElement('style');
    style.textContent = `
        .flight-card {
            transition: transform 0.2s ease-in-out, box-shadow 0.2s ease-in-out;
        }
        .flight-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,123,255,0.15);
        }
    `;
    document.head.appendChild(style);
});
</script>

</body>
</html>