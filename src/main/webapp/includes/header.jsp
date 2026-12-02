
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Music Store</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/styles/main.css?v=5">

</head>

<body>

<h1>Music Store</h1>

<nav>

    <a href="${pageContext.request.contextPath}/loadProducts">
        Home
    </a>

    |

    <a href="${pageContext.request.contextPath}/cart?action=cart">
        View Cart
    </a>

    |

    <a href="${pageContext.request.contextPath}/download?action=viewCookies">
        View All Cookies
    </a>

    |

    <a href="${pageContext.request.contextPath}/emailList">
        Email List
    </a>

</nav>

<hr>
