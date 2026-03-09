<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../common/header.jsp" %>

<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <h4 class="fw-bold mb-4"><i class="bi bi-airplane text-primary"></i> Add Flight</h4>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle"></i> ${error}</div>
                    </c:if>
                    <c:if test="${not empty success}">
                        <div class="alert alert-success"><i class="bi bi-check-circle"></i> ${success}</div>
                    </c:if>

                    <form:form id="addFlightForm" modelAttribute="flightDTO" method="post"
                               action="${pageContext.request.contextPath}/admin/addFlight">
                        <div class="row g-3">

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Flight Number</label>
                                <form:input path="flightNumber" cssClass="form-control"
                                            placeholder="Enter flight number"/>
                                <form:errors path="flightNumber" cssClass="text-danger small"/>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Capacity</label>
                                <form:input path="capacity" cssClass="form-control" type="number" min="1"/>
                                <form:errors path="capacity" cssClass="text-danger small"/>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Source</label>
                                <form:input path="source" cssClass="form-control"
                                            placeholder="Enter source city"/>
                                <form:errors path="source" cssClass="text-danger small"/>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Destination</label>
                                <form:input path="destination" cssClass="form-control"
                                            placeholder="Enter destination city"/>
                                <form:errors path="destination" cssClass="text-danger small"/>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Departure Time</label>
                                <form:input path="departureTime" cssClass="form-control" type="time"
                                            placeholder="HH:mm"/>
                                <form:errors path="departureTime" cssClass="text-danger small"/>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Arrival Time</label>
                                <form:input path="arrivalTime" cssClass="form-control" type="time"
                                            placeholder="HH:mm"/>
                                <form:errors path="arrivalTime" cssClass="text-danger small"/>
                            </div>

                            <div class="col-12">
                                <label class="form-label fw-semibold">Price per Seat</label>
                                <div class="input-group">
                                    <span class="input-group-text">$</span>
                                    <form:input path="pricePerSeat" cssClass="form-control"
                                                type="number" step="0.01" min="0"/>
                                </div>
                                <form:errors path="pricePerSeat" cssClass="text-danger small"/>
                            </div>

                            <div class="col-12 mt-2">
                                <button type="submit" class="btn btn-success w-100 py-2 fw-semibold">
                                    <i class="bi bi-plus-circle"></i> Add Flight
                                </button>
                            </div>

                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
