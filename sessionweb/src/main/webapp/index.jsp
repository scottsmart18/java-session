<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>

<head>
    <title>登  录</title>
</head>
<body>
<h1>登  录</h1>
<div>
    <%-- 这里提交的路径需要项目的路径 --%>
    <form action="${pageContext.request.contextPath}/req" method="post">
        <label for="name">用户名:</label>
        <input type="text" name="username" required></br>
        <label for="password">密  码:</label>
        <input type="password" name="password" required>
        <input type="submit" value="Submit">
    </form>
</div>
</body>
</html>