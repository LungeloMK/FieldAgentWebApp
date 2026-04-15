<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Error Page</title>
    </head>
    <body>
        <h1>Error</h1>

        <%
            String error = (String) request.getAttribute("error");
        %>

        <p>
            <b><%=error%></b>
        </p>

        <p>
            Click <a href="menu.jsp">here</a> to go back to the menu or
            <a href="index.html">here</a> to go back to the main page.
        </p>
    </body>
</html>