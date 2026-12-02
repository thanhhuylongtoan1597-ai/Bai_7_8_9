
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../includes/header.jsp" %>

<h2>Join our email list</h2>

<p>To join our email list, enter your name and email address below.</p>

<p class="error-message">
    <c:out value="${requestScope.message}"/>
</p>

<form action="${pageContext.request.contextPath}/emailList"
      method="post"
      class="register-form">

    <input type="hidden" name="action" value="add">

    <label for="firstName">First Name:</label>
    <input type="text"
           id="firstName"
           name="firstName"
           value="<c:out value='${requestScope.user.firstName}'/>"
           required>
    <br>

    <label for="lastName">Last Name:</label>
    <input type="text"
           id="lastName"
           name="lastName"
           value="<c:out value='${requestScope.user.lastName}'/>"
           required>
    <br>

    <label for="email">Email:</label>
    <input type="email"
           id="email"
           name="email"
           value="<c:out value='${requestScope.user.email}'/>"
           required>
    <br>

    <label>&nbsp;</label>
    <input type="submit" value="Join Now">

</form>

<%@ include file="../includes/footer.jsp" %>
