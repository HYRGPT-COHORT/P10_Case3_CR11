<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings - Flight Reservation System</title>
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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/user/myBookings">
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
                    <h2><i class="bi bi-book text-primary"></i> My Bookings</h2>
                    <p class="text-muted mb-0">Manage your flight reservations and view tickets</p>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/user/searchFlights" class="btn btn-primary">
                        <i class="bi bi-plus-circle"></i> Book New Flight
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Alert Messages -->
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle"></i> ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle"></i> ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- Bookings List -->
    <div class="row">
        <div class="col-12">
            <c:choose>
                <c:when test="${empty bookings}">
                    <!-- No Bookings -->
                    <div class="text-center py-5">
                        <i class="bi bi-bookmark-x text-muted" style="font-size: 4rem;"></i>
                        <h4 class="mt-3 text-muted">No Bookings Found</h4>
                        <p class="text-muted">You haven't made any flight bookings yet.</p>
                        <a href="${pageContext.request.contextPath}/user/searchFlights" class="btn btn-primary">
                            <i class="bi bi-search"></i> Search Flights
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <!-- Bookings Cards -->
                    <c:forEach var="booking" items="${bookings}">
                        <div class="card mb-3 shadow-sm">
                            <div class="card-header bg-light">
                                <div class="row align-items-center">
                                    <div class="col-md-8">
                                        <h6 class="mb-0">
                                            <i class="bi bi-airplane"></i> 
                                            Booking #${booking.bookingId}
                                        </h6>
                                    </div>
                                    <div class="col-md-4 text-md-end">
                                        <c:choose>
                                            <c:when test="${booking.status == 'CONFIRMED'}">
                                                <span class="badge bg-success">
                                                    <i class="bi bi-check-circle"></i> Confirmed
                                                </span>
                                            </c:when>
                                            <c:when test="${booking.status == 'CANCELLED'}">
                                                <span class="badge bg-danger">
                                                    <i class="bi bi-x-circle"></i> Cancelled
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-warning">
                                                    <i class="bi bi-clock"></i> ${booking.status}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6">
                                        <p class="mb-1">
                                            <strong><i class="bi bi-calendar-event"></i> Journey Date:</strong> 
                                            ${booking.journeyDate}
                                        </p>
                                        <p class="mb-1">
                                            <strong><i class="bi bi-calendar-plus"></i> Booking Date:</strong> 
                                            ${booking.bookingDate}
                                        </p>
                                    </div>
                                    <div class="col-md-6">
                                        <p class="mb-1">
                                            <strong><i class="bi bi-people"></i> Passengers:</strong> 
                                            ${booking.seats}
                                        </p>
                                        <p class="mb-1">
                                            <strong><i class="bi bi-currency-dollar"></i> Total Price:</strong> 
                                            $<fmt:formatNumber value="${booking.totalPrice}" pattern="#,##0.00"/>
                                        </p>
                                    </div>
                                </div>
                                
                                <div class="mt-3">
                                    <div class="btn-group" role="group">
                                        <a href="${pageContext.request.contextPath}/user/viewTickets/${booking.bookingId}" 
                                           class="btn btn-outline-primary btn-sm">
                                            <i class="bi bi-ticket-detailed"></i> View Tickets
                                        </a>
                                        
                                        <c:if test="${booking.status == 'CONFIRMED'}">
                                            <button type="button" class="btn btn-outline-danger btn-sm" 
                                                    onclick="confirmCancellation('${booking.bookingId}')">
                                                <i class="bi bi-x-circle"></i> Cancel Booking
                                            </button>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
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

<!-- Cancel Booking Modal -->
<div class="modal fade" id="cancelModal" tabindex="-1" aria-labelledby="cancelModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="cancelModalLabel">
                    <i class="bi bi-exclamation-triangle text-warning"></i> Confirm Cancellation
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to cancel this booking? This action cannot be undone.</p>
                <p class="text-muted small">
                    <strong>Note:</strong> Cancellation policies may apply. Please review terms and conditions.
                </p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x"></i> Keep Booking
                </button>
                <form id="cancelForm" method="post" style="display: inline;">
                    <button type="submit" class="btn btn-danger">
                        <i class="bi bi-check"></i> Yes, Cancel
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
function confirmCancellation(bookingId) {
    if (!bookingId) {
        console.error('Booking ID is required');
        return;
    }
    document.getElementById('cancelForm').action = 
        '${pageContext.request.contextPath}/user/cancelBooking/' + bookingId;
    new bootstrap.Modal(document.getElementById('cancelModal')).show();
}
</script>

</body>
</html>