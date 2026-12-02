
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="includes/header.jsp" %>

<h2>Downloads</h2>

<c:if test="${not empty sessionScope.product}">

    <h3>
        <c:out value="${sessionScope.product.description}"/>
    </h3>

    <p>
        Product Code:
        <c:out value="${sessionScope.product.id}"/>
    </p>

    <p>
        Price:
        <c:out value="${sessionScope.product.priceCurrencyFormat}"/>
    </p>

    <p>Thank you for registering. You can now access this album.</p>

</c:if>

<c:if test="${empty sessionScope.product}">
    <p>No album selected.</p>
</c:if>

<p>
    <a href="${pageContext.request.contextPath}/loadProducts">
        Return to Albums
    </a>
</p>

<p>
    <a href="${pageContext.request.contextPath}/download?action=viewCookies">
        View All Cookies
    </a>
</p>

<p>
    <a href="${pageContext.request.contextPath}/download?action=deleteCookies">
        Delete All Persistent Cookies
    </a>
</p>

<%@ include file="includes/footer.jsp" %>
