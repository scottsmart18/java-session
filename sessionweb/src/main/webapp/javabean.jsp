<%--
  Created by IntelliJ IDEA.
  User: niule
  Date: 2025/9/23
  Time: 11:36
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
    <jsp:useBean id="people" class="com.davidniu.pojo.People" scope="page"/>

    <jsp:setProperty name="people" property="id" value="1"/>
    <jsp:setProperty name="people" property="name" value="张三"/>
    <jsp:setProperty name="people" property="age" value="20"/>
    <jsp:setProperty name="people" property="address" value="北京"/>

    <h1>Javabean页面</h1>
    编号：<jsp:getProperty name="people" property="id"/><br>
    姓名：<jsp:getProperty name="people" property="name"/><br>
    年龄：<jsp:getProperty name="people" property="age"/><br>
    地址：<jsp:getProperty name="people" property="address"/><br>

</body>
</html>
