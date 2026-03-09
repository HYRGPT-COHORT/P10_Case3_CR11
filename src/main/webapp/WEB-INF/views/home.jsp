<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ include file="common/header.jsp" %>

<body class="bg-light d-flex flex-column min-vh-100">
<main class="flex-grow-1">
<div class="container mt-4">

    <!-- Two-card layout: Search Flights | User Actions -->
    <div class="row g-4">

        <!-- Search Flights Card -->
        <div class="col-md-6">
            <div class="card shadow-sm h-100">
                <div class="card-body p-4">
                    <h5 class="card-title fw-bold mb-3">
                        <i class="bi bi-search text-primary"></i> Search Flights
                    </h5>
                    <form:form action="${pageContext.request.contextPath}/searchFlights"
                               method="post" modelAttribute="flightSearchDTO">
                        <div class="mb-3">
                            <label class="form-label text-muted small">From</label>
                            <form:input path="source" cssClass="form-control"
                                        placeholder="Enter departure city"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label text-muted small">To</label>
                            <form:input path="destination" cssClass="form-control"
                                        placeholder="Enter destination city"/>
                        </div>
                        <c:if test="${not empty searchError}">
                            <div class="alert alert-warning py-2 mt-2 mb-0">
                                <i class="bi bi-exclamation-triangle"></i> ${searchError}
                            </div>
                        </c:if>
                        <button type="submit" class="btn btn-primary mt-3">
                            <i class="bi bi-search"></i> Search Flights
                        </button>
                    </form:form>
                </div>
            </div>
        </div>

        <!-- User Actions Card -->
        <div class="col-md-6">
            <div class="card shadow-sm h-100">
                <div class="card-body p-4 d-flex flex-column justify-content-center">
                    <h5 class="card-title fw-bold mb-3">
                        <i class="bi bi-person text-primary"></i> User Actions
                    </h5>
                    <c:choose>
                        <c:when test="${sessionScope.loggedInUser != null}">
                            <p class="text-muted">Welcome back, <strong>${sessionScope.loggedInUser.email}</strong>!</p>
                            <div class="d-grid gap-2">
                                <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                                    <a href="${pageContext.request.contextPath}/admin/dashboard"
                                       class="btn btn-primary">
                                        <i class="bi bi-speedometer2"></i> Admin Dashboard
                                    </a>
                                </c:if>
                                <c:if test="${sessionScope.loggedInUser.role == 'USER'}">
                                    <a href="${pageContext.request.contextPath}/user/dashboard"
                                       class="btn btn-primary">
                                        <i class="bi bi-speedometer2"></i> My Dashboard
                                    </a>
                                    <a href="${pageContext.request.contextPath}/user/myBookings"
                                       class="btn btn-outline-secondary">
                                        <i class="bi bi-book"></i> My Bookings
                                    </a>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/auth/logout"
                                   class="btn btn-outline-danger">
                                    <i class="bi bi-box-arrow-right"></i> Logout
                                </a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <p class="text-muted">Please login to book flights and access your account.</p>
                            <div class="d-grid gap-2">
                                <a href="${pageContext.request.contextPath}/auth/login"
                                   class="btn btn-primary">
                                    <i class="bi bi-box-arrow-in-right"></i> Login
                                </a>
                                <a href="${pageContext.request.contextPath}/auth/signup"
                                   class="btn btn-outline-secondary">
                                    <i class="bi bi-person-plus"></i> Sign Up
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

    </div>

    <!-- Search Results -->
    <c:if test="${not empty searchPerformed}">
        <div class="row mt-4">
            <div class="col-12">
                <div class="card shadow-sm">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0">
                            <i class="bi bi-airplane"></i> Search Results
                            <c:if test="${not empty flights}">
                                <span class="badge bg-white text-success ms-2">${fn:length(flights)} found</span>
                            </c:if>
                        </h5>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${empty flights}">
                                <div class="text-center py-4">
                                    <i class="bi bi-airplane-engines text-muted" style="font-size:3rem;"></i>
                                    <h5 class="mt-3 text-muted">No Flights Found</h5>
                                    <p class="text-muted">Try different cities or search without filters to see all flights.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="row g-3">
                                    <c:forEach var="flight" items="${flights}">
                                        <div class="col-md-6">
                                            <div class="card border-primary hover-card">
                                                <div class="card-header d-flex justify-content-between align-items-center">
                                                    <span class="fw-bold">${flight.flightNumber}</span>
                                                    <span class="badge bg-primary">$${flight.pricePerSeat}</span>
                                                </div>
                                                <div class="card-body">
                                                    <div class="row mb-3">
                                                        <div class="col-6">
                                                            <small class="text-muted">From</small><br>
                                                            <strong>${flight.source}</strong><br>
                                                            <small class="text-muted">${flight.departureTime}</small>
                                                        </div>
                                                        <div class="col-6">
                                                            <small class="text-muted">To</small><br>
                                                            <strong>${flight.destination}</strong><br>
                                                            <small class="text-muted">${flight.arrivalTime}</small>
                                                        </div>
                                                    </div>
                                                    <div class="row align-items-center">
                                                        <div class="col-6">
                                                            <select class="form-select form-select-sm"
                                                                    id="pax_${flight.flightId}">
                                                                <option value="1">1 Passenger</option>
                                                                <option value="2">2 Passengers</option>
                                                                <option value="3">3 Passengers</option>
                                                                <option value="4">4 Passengers</option>
                                                                <option value="5">5 Passengers</option>
                                                            </select>
                                                        </div>
                                                        <div class="col-6 d-grid">
                                                            <c:choose>
                                                                <c:when test="${sessionScope.loggedInUser != null}">
                                                                    <button class="btn btn-success btn-sm"
                                                                            onclick="bookFlight('${flight.flightId}')">
                                                                        <i class="bi bi-credit-card"></i> Book Now
                                                                    </button>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <a href="${pageContext.request.contextPath}/auth/login"
                                                                       class="btn btn-warning btn-sm">
                                                                        <i class="bi bi-box-arrow-in-right"></i> Login to Book
                                                                    </a>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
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

<script>
function bookFlight(flightId) {
    const journeyDate = document.querySelector('input[name="journeyDate"]')?.value
                        || new Date(Date.now() + 86400000).toISOString().split('T')[0];
    const seats = document.getElementById('pax_' + flightId)?.value || 1;
    window.location.href = '${pageContext.request.contextPath}/user/bookFlight?flightId='
                           + flightId + '&journeyDate=' + journeyDate + '&seats=' + seats;
}
</script>

<%@ include file="common/footer.jsp" %>
</main>
</body>
