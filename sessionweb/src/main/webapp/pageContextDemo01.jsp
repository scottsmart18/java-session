<%--
  Created by IntelliJ IDEA.
  User: niule
  Date: 2025/9/22
  Time: 15:46
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%--内置对象--%>
<%
    pageContext.setAttribute("name1","zhangsan01");//保存的数据只在一个页面中有效
    request.setAttribute("name2","zhangsan02");//保存的数据在一次请求中有效，请求转发有效，重定向无效
    session.setAttribute("name3","zhangsan03");//保存的数据在一次会话中有效
    application.setAttribute("name4","zhangsan04");//保存的数据在整个应用中有效
%>
<%-- 脚本片段中的代码会原封不动地保存到jsp.java中
     要求这里的代码必须符合java的语法--%>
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
