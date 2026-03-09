<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"    uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Sign Up</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

 <main class="flex-grow-1">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">Flight Reservation</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/auth/login">Login</a></li>
      </ul>
    </div>
  </div>
</nav>

<div class="container mt-5">
  <div class="row justify-content-center">
    <div class="col-md-6 col-lg-5">
      <div class="card shadow-sm">
        <div class="card-header bg-primary text-white"><h5 class="mb-0">Create Account</h5></div>
        <div class="card-body">

          <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
          </c:if>

          <form:form method="post"
                     action="${pageContext.request.contextPath}/auth/signup"
                     modelAttribute="userRegistrationDTO">

            <div class="mb-3">
              <label class="form-label" for="email">Email</label>
              <form:input path="email" id="email" type="email" cssClass="form-control"/>
              <form:errors path="email" cssClass="text-danger small"/>
            </div>

            <div class="mb-3">
              <label class="form-label" for="password">Password</label>
              <form:password path="password" id="password" cssClass="form-control"/>
              <form:errors path="password" cssClass="text-danger small"/>
            </div>

            <div class="mb-3">
              <label class="form-label" for="role">Role</label>
              <form:select path="role" id="role" cssClass="form-control" required="required">
                <form:option value="" label="Select Role" />
                <form:option value="USER" label="User" />
                <form:option value="ADMIN" label="Admin" />
              </form:select>
              <form:errors path="role" cssClass="text-danger small" />
            </div>

            <div class="d-grid">
              <button class="btn btn-primary" type="submit">Sign Up</button>
            </div>

          </form:form>

        </div>
      </div>
    </div>
  </div>
</div>
</main>


<jsp:include page="/WEB-INF/views/common/footer.jsp" />


