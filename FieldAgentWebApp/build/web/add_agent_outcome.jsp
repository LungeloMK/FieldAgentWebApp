<%@page import="za.ac.tut.entities.FieldAgent"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Agent Outcome Page</title>
    </head>
    <body>
        <h1>Add Agent Outcome</h1>

        <%
            FieldAgent agent = (FieldAgent) request.getAttribute("agent");
        %>

        <p>
            Field agent <b><%=agent.getName()%></b> has been registered successfully.
        </p>

        <p>
            Click <a href="menu.jsp">here</a> to go back to the menu or
            <a href="index.html">here</a> to go back to the main page.
        </p>
    </body>
</html>