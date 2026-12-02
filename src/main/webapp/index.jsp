
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="includes/header.jsp" %>

<c:if test="${cookie.firstName != null}">
    <p>
        Welcome back,
        <c:out value="${requestScope.welcomeName}"/>!
    </p>
</c:if>

<c:if test="${not empty cookie.userEmail.value}">
    <p>User Email: <c:out value="${cookie.userEmail.value}"/></p>
</c:if>

<h2>Albums</h2>

<table>
    <tr>
        <th>Description</th>
        <th>Price</th>
        <th>Shopping</th>
        <th>Download</th>
    </tr>

    <c:forEach var="product" items="${sessionScope.products}">

        <c:url var="cartUrl" value="/cart">
            <c:param name="action" value="cart"/>
            <c:param name="productCode" value="${product.id}"/>
        </c:url>

        <c:url var="downloadUrl" value="/download">
            <c:param name="action" value="checkUser"/>
            <c:param name="productCode" value="${product.id}"/>
        </c:url>

        <tr>
            <td>
                <c:out value="${product.description}"/>
            </td>

            <td>
                <c:out value="${product.priceCurrencyFormat}"/>
            </td>

            <td>
                <a class="btn" href="<c:out value='${cartUrl}'/>">
                    Add To Cart
                </a>
            </td>

            <td>
                <a class="btn" href="<c:out value='${downloadUrl}'/>">
                    Download
                </a>
            </td>
        </tr>

    </c:forEach>
</table>

<%@ include file="includes/footer.jsp" %>
