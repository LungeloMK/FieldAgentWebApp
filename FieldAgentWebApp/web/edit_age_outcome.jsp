<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Age Outcome Page</title>
    </head>
    <body>
        <h1>Edit Age Outcome</h1>

        <%
            String agentId = (String) request.getAttribute("agentId");
            Integer age = (Integer) request.getAttribute("age");
        %>

        <p>
            The age of field agent <b><%=agentId%></b> has been updated to <b><%=age%></b>.
        </p>

        <p>
            Click <a href="menu.jsp">here</a> to go back to the menu or
            <a href="index.html">here</a> to go back to the main page.
        </p>
    </body>
</html>