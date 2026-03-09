<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ include file="../common/header.jsp" %>

<div class="container mt-4">

    <!-- Page Title -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="fw-bold"><i class="bi bi-airplane-fill text-primary"></i> Flight Journey Status</h2>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <!-- Current Date Banner -->
    <div class="alert alert-info py-2 mb-4">
        <i class="bi bi-calendar3"></i> <strong>Current Date:</strong>
        <%@ page import="java.time.LocalDate" %>
        <%= LocalDate.now() %>
    </div>

    <!-- Tabs -->
    <ul class="nav nav-tabs mb-0" id="journeyTabs" role="tablist">
        <li class="nav-item" role="presentation">
            <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#upcoming" type="button">
                <i class="bi bi-calendar-event"></i> Upcoming Journeys
                <span class="badge bg-primary ms-1">${fn:length(upcomingJourneys)}</span>
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" data-bs-toggle="tab" data-bs-target="#completed" type="button">
                <i class="bi bi-calendar-check"></i> Completed Journeys
                <span class="badge bg-secondary ms-1">${fn:length(completedJourneys)}</span>
            </button>
        </li>
    </ul>

    <div class="tab-content border border-top-0 rounded-bottom bg-white p-0 mb-4">

        <!-- Upcoming Journeys Tab -->
        <div class="tab-pane fade show active" id="upcoming">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>Flight Number</th>
                            <th>Journey Date</th>
                            <th>Total Passengers</th>
                            <th>Total Bookings</th>
                            <th>Total Revenue</th>
                            <th>Days Until Journey</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="j" items="${upcomingJourneys}">
                            <tr>
                                <td><span class="badge bg-info text-dark fs-6">${j.flightNumber}</span></td>
                                <td>${j.journeyDate}</td>
                                <td>
                                    <i class="bi bi-people text-muted"></i>
                                    <span class="badge bg-primary ms-1">${j.totalPassengers}</span>
                                </td>
                                <td><span class="badge bg-secondary">${j.totalBookings}</span></td>
                                <td class="text-success fw-semibold">
                                    $<fmt:formatNumber value="${j.totalRevenue}" pattern="#,##0.00"/>
                                </td>
                                <td>${j.daysUntilJourney} days</td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty upcomingJourneys}">
                            <tr>
                                <td colspan="6" class="text-center text-muted py-4">
                                    <i class="bi bi-calendar-x fs-4"></i><br>No upcoming journeys found.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Completed Journeys Tab -->
        <div class="tab-pane fade" id="completed">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>Flight Number</th>
                            <th>Journey Date</th>
                            <th>Total Passengers</th>
                            <th>Total Bookings</th>
                            <th>Total Revenue</th>
                            <th>Days Since Journey</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="j" items="${completedJourneys}">
                            <tr>
                                <td><span class="badge bg-info text-dark fs-6">${j.flightNumber}</span></td>
                                <td>${j.journeyDate}</td>
                                <td>
                                    <i class="bi bi-people text-muted"></i>
                                    <span class="badge bg-primary ms-1">${j.totalPassengers}</span>
                                </td>
                                <td><span class="badge bg-secondary">${j.totalBookings}</span></td>
                                <td class="text-success fw-semibold">
                                    $<fmt:formatNumber value="${j.totalRevenue}" pattern="#,##0.00"/>
                                </td>
                                <td>${j.daysUntilJourney} days</td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty completedJourneys}">
                            <tr>
                                <td colspan="6" class="text-center text-muted py-4">
                                    <i class="bi bi-calendar-check fs-4"></i><br>No completed journeys found.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</div>

<%@ include file="../common/footer.jsp" %>
