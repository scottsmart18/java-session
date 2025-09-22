<%--
  Created by IntelliJ IDEA.
  User: niule
  Date: 2025/9/22
  Time: 17:22
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"  %>
<%@ taglib prefix="x" uri="http://java.sun.com/jsp/jstl/xml"  %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<h4>IF测试</h4>
<hr>
    <form action="coreif.jsp" method="get">
        <label for="name">用户名:</label>
        <input type="text" name="username" value="${param.username}"></br>
        <input type="submit" value="Submit">
    </form>
<c:if test="${param.username == 'admin'}" var="isAdmin">
    <c:out value="欢迎管理员"></c:out>
</c:if>
<c:out value="${isAdmin}"></c:out>
</body>
</html>
