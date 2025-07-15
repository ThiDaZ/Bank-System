<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 10/07/2025
  Time: 22:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>User | Dashboard</title>
</head>
<body>
<h1>User | Dashboard</h1>
<h2>Hello, ${pageContext.request.userPrincipal.name}</h2>
<a href="${pageContext.request.contextPath}/logout">Logout</a>

</body>
</html>
