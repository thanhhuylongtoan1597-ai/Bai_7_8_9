
<%@ page contentType="text/html;charset=UTF-8" %>

<%@ include file="includes/header.jsp" %>

<h2>Cookies Deleted</h2>

<p>All persistent cookies have been deleted.</p>

<p>You will need to register again to download music.</p>

<p>
    <a href="${pageContext.request.contextPath}/download?action=viewCookies">
        View All Cookies
    </a>
</p>

<p>
    <a href="${pageContext.request.contextPath}/loadProducts">
        Return to Albums
    </a>
</p>

<%@ include file="includes/footer.jsp" %>
