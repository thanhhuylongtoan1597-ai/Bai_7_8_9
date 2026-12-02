<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="includes/header.jsp" %>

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

    <tr>
        <td>86 (the band) - True Life Songs and Pictures</td>
        <td>$14.95</td>
        <td>
            <a class="btn"
               href="cart?action=cart&amp;productCode=86%20(the%20band)">
                Add To Cart
            </a>
        </td>
        <td>
            <a class="btn"
               href="download?action=checkUser&amp;productCode=86%20(the%20band)">
                Download
            </a>
        </td>
    </tr>

    <tr>
        <td>Paddlefoot - The first CD</td>
        <td>$12.95</td>
        <td>
            <a class="btn"
               href="cart?action=cart&amp;productCode=Paddlefoot01">
                Add To Cart
            </a>
        </td>
        <td>
            <a class="btn"
               href="download?action=checkUser&amp;productCode=Paddlefoot01">
                Download
            </a>
        </td>
    </tr>

    <tr>
        <td>Paddlefoot - The second CD</td>
        <td>$14.95</td>
        <td>
            <a class="btn"
               href="cart?action=cart&amp;productCode=Paddlefoot02">
                Add To Cart
            </a>
        </td>
        <td>
            <a class="btn"
               href="download?action=checkUser&amp;productCode=Paddlefoot02">
                Download
            </a>
        </td>
    </tr>

    <tr>
        <td>Joe Rut - Genuine Wood Grained Finish</td>
        <td>$14.95</td>
        <td>
            <a class="btn"
               href="cart?action=cart&amp;productCode=JoeRut">
                Add To Cart
            </a>
        </td>
        <td>
            <a class="btn"
               href="download?action=checkUser&amp;productCode=JoeRut">
                Download
            </a>
        </td>
    </tr>
</table>

<%@ include file="includes/footer.jsp" %>