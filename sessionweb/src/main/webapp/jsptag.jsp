<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
    <jsp:forward page="/jsptag2.jsp">
        <jsp:param name="name" value="davidniu"></jsp:param>
        <jsp:param name="age" value="12"></jsp:param>
    </jsp:forward>
</body>
</html>