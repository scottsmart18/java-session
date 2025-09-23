<%@ page import="java.util.ArrayList" %><%--
  Created by IntelliJ IDEA.
  User: niule
  Date: 2025/9/23
  Time: 10:31
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"  %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%
        ArrayList<String> people = new ArrayList<String>();
        people.add(0,"张三");
        people.add(1,"李四");
        people.add(2,"王五");
        people.add(3,"赵六");
        people.add(4,"田七");
        request.setAttribute("people",people);
%>
<c:forEach var="person" items="${people}" varStatus="status">
    <c:out value="${status.index}"></c:out> - <c:out value="${person}"></c:out><br>
</c:forEach>
<hr>
<c:forEach var="person" items="${people}" begin="1" end="3" step="2">
    <c:out value="${person}"></c:out><br>
</c:forEach>
</body>
</html>
