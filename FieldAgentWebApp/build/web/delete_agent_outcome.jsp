<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Agent Outcome Page</title>
    </head>
    <body>
        <h1>Delete Agent Outcome</h1>

        <%
            String agentId = (String) request.getAttribute("agentId");
        %>

        <p>
            Field agent <b><%=agentId%></b> has been removed successfully.
        </p>

        <p>
            Click <a href="menu.jsp">here</a> to go back to the menu or
            <a href="index.html">here</a> to go back to the main page.
        </p>
    </body>
</html>