<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 10/07/2025
  Time: 23:02
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin | Dashboard</title>
</head>
<body>
<h1>Admin | Dashboard</h1>
<h2>Hello, ${pageContext.request.userPrincipal.name}</h2>
<h3></h3>
<a href="${pageContext.request.contextPath}/logout">Logout</a>
</body>
</html>
