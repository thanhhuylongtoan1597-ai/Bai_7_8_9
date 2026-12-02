<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="includes/header.jsp" %>

<h2>Register</h2>

<p>To download music, please enter your information below.</p>

<p><c:out value="${message}"/></p>

<form class="register-form"
      action="${pageContext.request.contextPath}/download"
      method="post">

    <input type="hidden" name="action" value="registerUser">

    <label>First Name:</label>
    <input type="text" name="firstName" required>
    <br>

    <label>Last Name:</label>
    <input type="text" name="lastName" required>
    <br>

    <label>Email:</label>
    <input type="email" name="email" required>
    <br>

    <label>&nbsp;</label>
    <input type="submit" value="Register">

</form>

<%@ include file="includes/footer.jsp" %>