
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="includes/header.jsp" %>

<h2>Cookies</h2>

<p>Here are all the cookies that your browser has sent to this application.</p>

<table>
    <tr>
        <th>Cookie Name</th>
        <th>Cookie Value</th>
    </tr>

    <c:forEach var="item" items="${cookie}">
        <tr>
            <td>
                <c:out value="${item.value.name}"/>
            </td>
            <td>
                <c:out value="${item.value.value}"/>
            </td>
        </tr>
    </c:forEach>
</table>

<p>
    <a href="${pageContext.request.contextPath}/download?action=deleteCookies">
        Delete All Persistent Cookies
    </a>
</p>

<p>
    <a href="${pageContext.request.contextPath}/loadProducts">
        Return to Albums
    </a>
</p>

<%@ include file="includes/footer.jsp" %>
