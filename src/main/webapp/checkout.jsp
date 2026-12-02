<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="includes/header.jsp" %>

<h2>Checkout</h2>

<c:if test="${empty cart.items}">
    <p>Your cart is empty.</p>
</c:if>

<c:if test="${not empty cart.items}">

    <table>
        <tr>
            <th>Quantity</th>
            <th>Description</th>
            <th>Price</th>
            <th>Amount</th>
        </tr>

        <c:forEach var="item" items="${cart.items}">
            <tr>
                <td>
                    <c:out value="${item.quantity}"/>
                </td>

                <td>
                    <c:out value="${item.product.description}"/>
                </td>

                <td class="right">
                    <c:out value="${item.product.priceCurrencyFormat}"/>
                </td>

                <td class="right">
                    <c:out value="${item.totalCurrencyFormat}"/>
                </td>
            </tr>
        </c:forEach>

        <tr>
            <td colspan="3" class="right">
                <b>Total:</b>
            </td>

            <td class="right">
                <b>
                    <c:out value="${cart.totalAmountCurrencyFormat}"/>
                </b>
            </td>
        </tr>
    </table>

</c:if>

<br>

<form action="${pageContext.request.contextPath}/cart" method="post">

    <input type="hidden" name="action" value="shop">
    <input type="submit" value="Continue Shopping">

</form>

<br>

<form action="${pageContext.request.contextPath}/cart" method="post">

    <input type="hidden" name="action" value="cancel">
    <input type="submit" value="Menu">

</form>

<%@ include file="includes/footer.jsp" %>