<%--
  Created by IntelliJ IDEA.
  User: niule
  Date: 2025/9/22
  Time: 14:58
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
    <%@ include file="common/header.jsp" %>
        <h1>JSP页面主体</h1>
    <%@ include file="common/footer.jsp" %>
<hr>
<jsp:include page="/common/header.jsp" />
    <h1>网页主体</h1>
<jsp:include page="/common/footer.jsp" />

</body>
</html>
