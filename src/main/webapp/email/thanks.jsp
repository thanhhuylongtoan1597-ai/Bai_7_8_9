
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../includes/header.jsp" %>

<h2>Thanks for joining our email list</h2>

<p>Here is the information that you entered:</p>

<div class="user-info">

    <label>First Name:</label>
    <span>
        <c:out value="${requestScope.user.firstName}"/>
    </span>
    <br>

    <label>Last Name:</label>
    <span>
        <c:out value="${requestScope.user.lastName}"/>
    </span>
    <br>

    <label>Email:</label>
    <span>
        <c:out value="${requestScope.user.email}"/>
    </span>
    <br>

</div>

<p>To enter another email address, click the Return button.</p>

<form action="${pageContext.request.contextPath}/emailList"
      method="get">

    <input type="hidden" name="action" value="return">
    <input type="submit" value="Return">

</form>

<hr>

<h2>Additional Information</h2>

<p>
    <strong>Current Date:</strong>
    ${requestScope.currentDate}
</p>

<h3>First Two Users</h3>

<c:if test="${not empty sessionScope.users}">

    <p>
        <strong>User 1:</strong>
        <c:out value="${sessionScope.users[0].firstName}"/>
        <c:out value="${sessionScope.users[0].lastName}"/>
        -
        <c:out value="${sessionScope.users[0].email}"/>
    </p>

</c:if>

<c:choose>

    <c:when test="${sessionScope.users.size() >= 2}">

        <p>
            <strong>User 2:</strong>
            <c:out value="${sessionScope.users[1].firstName}"/>
            <c:out value="${sessionScope.users[1].lastName}"/>
            -
            <c:out value="${sessionScope.users[1].email}"/>
        </p>

    </c:when>

    <c:otherwise>
        <p>User 2: No user registered yet.</p>
    </c:otherwise>

</c:choose>

<h3>Customer Service</h3>

<p>
    Customer Service Email:
    <a href="mailto:${initParam.custServEmail}">
        ${initParam.custServEmail}
    </a>
</p>

<%@ include file="../includes/footer.jsp" %>
