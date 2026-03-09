<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../common/header.jsp" %>

<div class="container mt-4">

    <!-- Page Title -->
    <div class="mb-4">
        <h2 class="fw-bold"><i class="bi bi-shield-check text-primary"></i> Admin Dashboard</h2>
        <p class="text-muted mb-0">Welcome, <strong>${sessionScope.loggedInUser.email}</strong>!</p>
    </div>

    <!-- Flight Management -->
    <h5 class="mb-3"><i class="bi bi-airplane text-secondary"></i> Flight Management</h5>
    <div class="row g-4">
        <div class="col-md-6">
            <div class="card h-100 shadow-sm hover-card">
                <div class="card-body text-center p-5">
                    <div class="mb-3">
                        <span class="rounded-circle d-inline-flex align-items-center justify-content-center bg-primary"
                              style="width:64px;height:64px;">
                            <i class="bi bi-plus-lg text-white fs-3"></i>
                        </span>
                    </div>
                    <h5 class="card-title fw-bold">Add New Flight</h5>
                    <p class="card-text text-muted small">Create new flight routes and schedules for your airline.</p>
                    <a href="${pageContext.request.contextPath}/admin/addFlight" class="btn btn-primary">
                        <i class="bi bi-plus-circle"></i> Add Flight
                    </a>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card h-100 shadow-sm hover-card">
                <div class="card-body text-center p-5">
                    <div class="mb-3">
                        <span class="rounded-circle d-inline-flex align-items-center justify-content-center bg-success"
                              style="width:64px;height:64px;">
                            <i class="bi bi-list-ul text-white fs-3"></i>
                        </span>
                    </div>
                    <h5 class="card-title fw-bold">View Flights</h5>
                    <p class="card-text text-muted small">View and manage all existing flight schedules and journeys.</p>
                    <a href="${pageContext.request.contextPath}/admin/viewFlights" class="btn btn-success">
                        <i class="bi bi-list-check"></i> View Flights
                    </a>
                </div>
            </div>
        </div>
    </div>

</div>

<%@ include file="../common/footer.jsp" %>
