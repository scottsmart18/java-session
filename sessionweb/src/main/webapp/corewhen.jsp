<%--
  Created by IntelliJ IDEA.
  User: niule
  Date: 2025/9/22
  Time: 17:55
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"  %>
<html>
<head>
    <title>Title</title>
</head>
<body>
    <c:set var="score" value="85"></c:set>
<c:choose>
    <c:when test="${score >= 90}">
        <h3>A</h3>
    </c:when>
    <c:when test="${score >= 80}">
        <h3>B</h3>
    </c:when>
    <c:when test="${score >= 70}">
        <h3>C</h3>
    </c:when>
    <c:when test="${score >= 60}">
        <h3>D</h3>
    </c:when>
    <c:otherwise>
        <h3>F</h3>
    </c:otherwise>
</c:choose>
</body>
</html>
