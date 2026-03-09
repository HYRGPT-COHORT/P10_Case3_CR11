<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${errorTitle} - Flight Reservation System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/user/searchFlights">
            <i class="bi bi-airplane"></i> Flight Reservation
        </a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/home">
                        <i class="bi bi-house"></i> Home
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow-sm border-danger">
                <div class="card-header bg-danger text-white">
                    <h4 class="mb-0">
                        <i class="bi bi-exclamation-triangle"></i> ${errorTitle}
                    </h4>
                </div>
                <div class="card-body p-4">
                    
                    <!-- Main Error Message -->
                    <div class="alert alert-danger d-flex align-items-center" role="alert">
                        <i class="bi bi-exclamation-circle-fill me-3 fs-4"></i>
                        <div>
                            <strong>Error:</strong> ${errorMessage}
                        </div>
                    </div>

                    <!-- Error Details -->
                    <c:if test="${not empty errorDetails}">
                        <div class="alert alert-info" role="alert">
                            <i class="bi bi-info-circle"></i> <strong>What can you do?</strong><br>
                            ${errorDetails}
                        </div>
                    </c:if>

                    <!-- Technical Information -->
                    <c:if test="${not empty requestUrl}">
                        <div class="mt-3">
                            <small class="text-muted">
                                <strong>Request URL:</strong> ${requestUrl}<br>
                                <strong>Timestamp:</strong> <%= new java.util.Date() %>
                            </small>
                        </div>
                    </c:if>

                    <!-- Action Buttons -->
                    <div class="mt-4 d-grid gap-2 d-md-flex justify-content-md-center">
                        <button onclick="history.back()" class="btn btn-outline-primary">
                            <i class="bi bi-arrow-left"></i> Go Back
                        </button>
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
                            <i class="bi bi-house"></i> Home Page
                        </a>
                        <c:if test="${not empty sessionScope.loggedInUser}">
                            <a href="${pageContext.request.contextPath}/user/dashboard" class="btn btn-outline-success">
                                <i class="bi bi-speedometer2"></i> Dashboard
                            </a>
                        </c:if>
                    </div>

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
</body>
</html>