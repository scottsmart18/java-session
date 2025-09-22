<%--
  Created by IntelliJ IDEA.
  User: niule
  Date: 2025/9/22
  Time: 16:18
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%
    //通过pageContext获取保存的值
    String name1 = (String)pageContext.findAttribute("name1");
    String name2 = (String)pageContext.findAttribute("name2");
    String name3 = (String)pageContext.findAttribute("name3");
    String name4 = (String)pageContext.findAttribute("name4");
    String name5 = (String)pageContext.findAttribute("name5");
%>
<%-- 使用EL表达式输出结果 --%>
name1 = ${name1} <br>
name2 = ${name2} <br>
name3 = ${name3} <br>
name4 = ${name4} <br>
name5 = ${name5} <br>
</body>
</html>
