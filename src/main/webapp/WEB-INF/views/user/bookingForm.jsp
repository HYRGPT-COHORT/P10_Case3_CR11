<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Flight - Flight Reservation System</title>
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
                        <i class="bi bi-person-circle"></i> User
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
                    <h2><i class="bi bi-airplane-fill text-primary"></i> Book Your Flight</h2>
                    <p class="text-muted mb-0">Complete passenger details for your booking</p>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/user/searchFlights" class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Back to Search
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Flight Summary -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-info text-white">
                    <h5 class="mb-0">
                        <i class="bi bi-airplane-engines"></i> Flight Summary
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
                                <small class="text-muted">${journeyDate}</small>
                            </div>
                        </div>
                        <div class="col-md-3 mb-3">
                            <div class="text-center p-3 bg-light rounded">
                                <h6 class="mb-1">Passengers</h6>
                                <h4 class="text-warning mb-1" id="passengerCount">${seats}</h4>
                                <small class="text-muted" id="totalPriceDisplay">
                                    $<span id="calculatedTotal"><fmt:formatNumber value="${flight.pricePerSeat * seats}" pattern="#,##0.00"/></span> Total
                                </small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Error Messages -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle"></i> ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- Booking Form -->
    <div class="row">
        <div class="col-12">
            <form:form method="post" 
                       action="${pageContext.request.contextPath}/user/completeBooking"
                       modelAttribute="bookingSession">
                
                <!-- Hidden fields to maintain flight and booking details -->
                <form:hidden path="flightId"/>
                <form:hidden path="journeyDate"/>
                <form:hidden path="seats"/>
                <form:hidden path="pricePerSeat"/>
                
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0">
                            <i class="bi bi-people"></i> Passenger Details
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div>
                                <p class="text-muted mb-0">
                                    Please provide details for all passengers. 
                                    All fields are required for booking completion.
                                </p>
                            </div>
                            <div>
                                <button type="button" class="btn btn-outline-primary btn-sm" onclick="addPassenger()">
                                    <i class="bi bi-person-plus"></i> Add Passenger
                                </button>
                                <button type="button" class="btn btn-outline-danger btn-sm" onclick="removePassenger()">
                                    <i class="bi bi-person-dash"></i> Remove
                                </button>
                            </div>
                        </div>
                        
                        <div id="passengersContainer">
                            <!-- Passenger forms will be dynamically created by JavaScript -->
                        </div>
                        
                        <!-- Terms and Conditions -->
                        <div class="form-check mb-3">
                            <input class="form-check-input" type="checkbox" value="" 
                                   id="termsCheck" required>
                            <label class="form-check-label" for="termsCheck">
                                I agree to the <a href="#" target="_blank">Terms and Conditions</a> 
                                and <a href="#" target="_blank">Privacy Policy</a> 
                                <span class="text-danger">*</span>
                            </label>
                        </div>
                        
                        <!-- Submit Buttons -->
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="${pageContext.request.contextPath}/" 
                               class="btn btn-outline-secondary btn-lg me-md-2">
                                <i class="bi bi-x"></i> Cancel
                            </a>
                            <button type="submit" class="btn btn-success btn-lg">
                                <i class="bi bi-check-circle"></i> Confirm Booking
                            </button>
                        </div>
                    </div>
                </div>
            </form:form>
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

<script>
let passengerCount = parseInt('${seats}');
const maxSeats = parseInt('${seats}');
const pricePerSeat = parseFloat('${flight.pricePerSeat}');

// Initialize passenger forms if none exist
document.addEventListener('DOMContentLoaded', function() {
    const container = document.getElementById('passengersContainer');
    const existingPassengers = container.querySelectorAll('.passenger-section');
    
    console.log('Existing passengers on load:', existingPassengers.length);
    console.log('Max seats needed:', maxSeats);
    
    // Always create the required number of passenger forms
    container.innerHTML = ''; // Clear any existing content
    for (let i = 0; i < maxSeats; i++) {
        addPassengerForm(i);
    }
    console.log('Created', maxSeats, 'passenger forms');
    
    updatePassengerCount();
    
    // Add form validation
    const form = document.querySelector('form');
    if (form) {
        form.addEventListener('submit', function(e) {
            if (!validateFormBeforeSubmit()) {
                e.preventDefault();
                return false;
            }
        });
    }
});

function addPassenger() {
    const container = document.getElementById('passengersContainer');
    const existingPassengers = container.querySelectorAll('.passenger-section');
    
    const newIndex = existingPassengers.length;
    addPassengerForm(newIndex);
    passengerCount = existingPassengers.length + 1;
    updatePassengerCount();
    reindexPassengers();
}

function addPassengerForm(index) {
    const container = document.getElementById('passengersContainer');
    
    // Create passenger section div
    const passengerDiv = document.createElement('div');
    passengerDiv.className = 'passenger-section mb-4 p-3 bg-light rounded';
    passengerDiv.setAttribute('data-passenger-index', index);
    
    // Create header section
    const headerDiv = document.createElement('div');
    headerDiv.className = 'd-flex justify-content-between align-items-center mb-3';
    
    const headerTitle = document.createElement('h6');
    headerTitle.className = 'mb-0';
    headerTitle.innerHTML = '<i class="bi bi-person-fill text-primary"></i> Passenger <span class="passenger-number">' + (index + 1) + '</span>';
    headerDiv.appendChild(headerTitle);
    
    // Add remove button for passengers after the first one
    if (index > 0) {
        const removeBtn = document.createElement('button');
        removeBtn.type = 'button';
        removeBtn.className = 'btn btn-outline-danger btn-sm';
        removeBtn.innerHTML = '<i class="bi bi-trash"></i>';
        removeBtn.onclick = function() { removeSpecificPassenger(this); };
        headerDiv.appendChild(removeBtn);
    }
    
    passengerDiv.appendChild(headerDiv);
    
    // Create form row
    const formRow = document.createElement('div');
    formRow.className = 'row';
    
    // Full Name field
    const nameCol = document.createElement('div');
    nameCol.className = 'col-md-6 mb-3';
    
    const nameLabel = document.createElement('label');
    nameLabel.setAttribute('for', 'passengers' + index + '.passengerName');
    nameLabel.className = 'form-label';
    nameLabel.innerHTML = 'Full Name <span class="text-danger">*</span>';
    
    const nameInput = document.createElement('input');
    nameInput.type = 'text';
    nameInput.name = 'passengers[' + index + '].passengerName';
    nameInput.id = 'passengers' + index + '.passengerName';
    nameInput.className = 'form-control';
    nameInput.placeholder = 'Enter full name as per ID';
    nameInput.required = true;
    
    nameCol.appendChild(nameLabel);
    nameCol.appendChild(nameInput);
    formRow.appendChild(nameCol);
    
    // Age field
    const ageCol = document.createElement('div');
    ageCol.className = 'col-md-3 mb-3';
    
    const ageLabel = document.createElement('label');
    ageLabel.setAttribute('for', 'passengers' + index + '.age');
    ageLabel.className = 'form-label';
    ageLabel.innerHTML = 'Age <span class="text-danger">*</span>';
    
    const ageInput = document.createElement('input');
    ageInput.type = 'number';
    ageInput.name = 'passengers[' + index + '].age';
    ageInput.id = 'passengers' + index + '.age';
    ageInput.className = 'form-control';
    ageInput.min = '1';
    ageInput.max = '120';
    ageInput.placeholder = 'Age';
    ageInput.required = true;
    
    ageCol.appendChild(ageLabel);
    ageCol.appendChild(ageInput);
    formRow.appendChild(ageCol);
    
    // Gender field
    const genderCol = document.createElement('div');
    genderCol.className = 'col-md-3 mb-3';
    
    const genderLabel = document.createElement('label');
    genderLabel.setAttribute('for', 'passengers' + index + '.gender');
    genderLabel.className = 'form-label';
    genderLabel.innerHTML = 'Gender <span class="text-danger">*</span>';
    
    const genderSelect = document.createElement('select');
    genderSelect.name = 'passengers[' + index + '].gender';
    genderSelect.id = 'passengers' + index + '.gender';
    genderSelect.className = 'form-select';
    genderSelect.required = true;
    
    // Add options
    const defaultOption = document.createElement('option');
    defaultOption.value = '';
    defaultOption.textContent = 'Select Gender';
    genderSelect.appendChild(defaultOption);
    
    const maleOption = document.createElement('option');
    maleOption.value = 'Male';
    maleOption.textContent = 'Male';
    genderSelect.appendChild(maleOption);
    
    const femaleOption = document.createElement('option');
    femaleOption.value = 'Female';
    femaleOption.textContent = 'Female';
    genderSelect.appendChild(femaleOption);
    
    const otherOption = document.createElement('option');
    otherOption.value = 'Other';
    otherOption.textContent = 'Other';
    genderSelect.appendChild(otherOption);
    
    genderCol.appendChild(genderLabel);
    genderCol.appendChild(genderSelect);
    formRow.appendChild(genderCol);
    
    passengerDiv.appendChild(formRow);
    container.appendChild(passengerDiv);
}

function removePassenger() {
    const container = document.getElementById('passengersContainer');
    const passengers = container.querySelectorAll('.passenger-section');
    
    if (passengers.length <= 1) {
        alert('At least one passenger is required for booking.');
        return;
    }
    
    const lastPassenger = passengers[passengers.length - 1];
    if (lastPassenger) {
        lastPassenger.remove();
        passengerCount = passengers.length - 1;
        updatePassengerCount();
        reindexPassengers();
    }
}

function removeSpecificPassenger(btn) {
    const container = document.getElementById('passengersContainer');
    const passengers = container.querySelectorAll('.passenger-section');
    
    if (passengers.length <= 1) {
        alert('At least one passenger is required for booking.');
        return;
    }
    
    const passengerElement = btn.closest('.passenger-section');
    if (passengerElement) {
        passengerElement.remove();
        passengerCount = passengers.length - 1;
        updatePassengerCount();
        reindexPassengers();
    }
}

function updatePassengerCount() {
    const container = document.getElementById('passengersContainer');
    const currentPassengers = container.querySelectorAll('.passenger-section').length;
    
    document.getElementById('passengerCount').textContent = currentPassengers;
    document.getElementById('calculatedTotal').textContent = (pricePerSeat * currentPassengers).toLocaleString('en-US', {minimumFractionDigits: 2});
    
    // Update the hidden seats field to reflect current passenger count
    const seatsField = document.querySelector('input[name="seats"]');
    if (seatsField) {
        seatsField.value = currentPassengers;
    }
}

function updatePassengerNumbers() {
    const passengerSections = document.querySelectorAll('.passenger-section');
    passengerSections.forEach((section, index) => {
        const numberSpan = section.querySelector('.passenger-number');
        if (numberSpan) {
            numberSpan.textContent = index + 1;
        }
    });
}

function reindexPassengers() {
    const passengerSections = document.querySelectorAll('.passenger-section');
    console.log('Reindexing', passengerSections.length, 'passenger sections');
    
    passengerSections.forEach((section, newIndex) => {
        section.setAttribute('data-passenger-index', newIndex);
        
        // Update passenger number display
        const numberSpan = section.querySelector('.passenger-number');
        if (numberSpan) {
            numberSpan.textContent = newIndex + 1;
        }
        
        // Update all form field names and IDs
        const nameInput = section.querySelector('input[name*="passengerName"]');
        const ageInput = section.querySelector('input[name*="age"]');
        const genderSelect = section.querySelector('select[name*="gender"]');
        
        const nameLabel = section.querySelector('label[for*="passengerName"]');
        const ageLabel = section.querySelector('label[for*="age"]');
        const genderLabel = section.querySelector('label[for*="gender"]');
        
        if (nameInput) {
            nameInput.name = 'passengers[' + newIndex + '].passengerName';
            nameInput.id = 'passengers' + newIndex + '.passengerName';
        }
        if (ageInput) {
            ageInput.name = 'passengers[' + newIndex + '].age';
            ageInput.id = 'passengers' + newIndex + '.age';
        }
        if (genderSelect) {
            genderSelect.name = 'passengers[' + newIndex + '].gender';
            genderSelect.id = 'passengers' + newIndex + '.gender';
        }
        
        if (nameLabel) nameLabel.setAttribute('for', 'passengers' + newIndex + '.passengerName');
        if (ageLabel) ageLabel.setAttribute('for', 'passengers' + newIndex + '.age');
        if (genderLabel) genderLabel.setAttribute('for', 'passengers' + newIndex + '.gender');
        
        // Show/hide remove button based on index
        const removeBtn = section.querySelector('.btn-outline-danger');
        if (removeBtn) {
            if (newIndex === 0) {
                removeBtn.style.display = 'none';
            } else {
                removeBtn.style.display = '';
                removeBtn.onclick = function() { removeSpecificPassenger(this); };
            }
        }
    });
    
    console.log('Reindexing completed');
}

// Form validation and debugging before submission
function validateFormBeforeSubmit() {
    console.log('=== Form Validation Start ===');
    
    const form = document.querySelector('form');
    const formData = new FormData(form);
    
    console.log('Form data entries:');
    for (let [key, value] of formData.entries()) {
        console.log(key + ':', value);
    }
    
    // Check for empty passenger fields
    const passengerFields = [];
    for (let [key, value] of formData.entries()) {
        if (key.includes('passengers[') && key.includes('].')) {
            passengerFields.push({key: key, value: value});
        }
    }
    
    console.log('Found passenger fields:', passengerFields.length);
    
    // Basic validation - ensure we have at least one complete passenger
    let hasValidPassenger = false;
    const passengerGroups = {};
    
    for (let field of passengerFields) {
        const match = field.key.match(/passengers\[(\d+)\]\.(\w+)/);
        if (match) {
            const index = match[1];
            const fieldName = match[2];
            
            if (!passengerGroups[index]) {
                passengerGroups[index] = {};
            }
            passengerGroups[index][fieldName] = field.value;
        }
    }
    
    console.log('Passenger groups:', passengerGroups);
    
    for (let index in passengerGroups) {
        const passenger = passengerGroups[index];
        if (passenger.passengerName && passenger.passengerName.trim() !== '' &&
            passenger.age && passenger.age !== '' &&
            passenger.gender && passenger.gender !== '') {
            hasValidPassenger = true;
            break;
        }
    }
    
    if (!hasValidPassenger) {
        alert('Please fill in all passenger details before submitting.');
        return false;
    }
    
    console.log('=== Form Validation Passed ===');
    return true;
}

// Add form validation on submit
document.addEventListener('DOMContentLoaded', function() {
    // This is now handled in the main DOMContentLoaded function above
});
</script>

<style>
.passenger-section {
    border-left: 4px solid #007bff;
}

.form-label {
    font-weight: 600;
}

.card-header h5 {
    text-shadow: none;
}
</style>

</body>
</html>