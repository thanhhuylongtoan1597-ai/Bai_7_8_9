<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="includes/header.jsp" %>

<h2>Your Cart</h2>

<p style="color: red;">
    <c:out value="${message}"/>
</p>

<c:if test="${empty cart.items}">
    <p>Your cart is empty.</p>
</c:if>

<table>
    <tr>
        <th>Quantity</th>
        <th>Description</th>
        <th>Price</th>
        <th>Amount</th>
        <th>Action</th>
    </tr>

    <c:forEach var="item" items="${cart.items}">

        <tr>
            <td>
                <form action="cart" method="post">

                    <input type="hidden"
                           name="action" value="update">

                    <input type="hidden"
                           name="productCode"
                           value="<c:out value='${item.product.id}'/>">

                    <input type="number"
                           name="quantity"
                           min="0"
                           value="<c:out value='${item.quantity}'/>">

                    <input type="submit" value="Update">

                </form>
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

            <td>
                <c:url var="removeUrl" value="/cart">
                    <c:param name="action" value="cart"/>
                    <c:param name="productCode"
                             value="${item.product.id}"/>
                    <c:param name="quantity" value="0"/>
                </c:url>

                <a class="btn"
                   href="<c:out value='${removeUrl}'/>">
                    Remove Item
                </a>
            </td>
        </tr>

    </c:forEach>
</table>

<p>
    To change the quantity, enter the new quantity
    and click Update.
</p>

<form action="cart" method="post">

    <input type="hidden" name="action" value="shop">

    <input type="submit" value="Continue Shopping">

</form>

<br>

<form action="cart" method="post">

    <input type="hidden" name="action" value="checkout">

    <input type="submit" value="Checkout">

</form>

<%@ include file="includes/footer.jsp" %>