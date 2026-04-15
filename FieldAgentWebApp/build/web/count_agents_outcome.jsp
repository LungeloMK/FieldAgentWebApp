<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Count Agents Outcome Page</title>
    </head>
    <body>
        <h1>Count Agents Outcome</h1>

        <%
            Integer total = (Integer) request.getAttribute("total");
        %>

        <p>
            There are <b><%=total%></b> registered field agents.
        </p>

        <p>
            Click <a href="menu.jsp">here</a> to go back to the menu or
            <a href="index.html">here</a> to go back to the main page.
        </p>
    </body>
</html>