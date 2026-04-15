<%@page import="za.ac.tut.entities.FieldAgent"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Agent Outcome Page</title>
    </head>
    <body>
        <h1>Search Agent Outcome</h1>

        <%
            FieldAgent agent = (FieldAgent) request.getAttribute("agent");
        %>

        <%
            if (agent != null) {
        %>
        <table border="1">
            <tr><td>Agent ID:</td><td><%=agent.getAgentId()%></td></tr>
            <tr><td>Name:</td><td><%=agent.getName()%></td></tr>
            <tr><td>Age:</td><td><%=agent.getAge()%></td></tr>
            <tr><td>Gender:</td><td><%=agent.getGender()%></td></tr>
            <tr><td>Date of Birth:</td><td><%=agent.getDob()%></td></tr>
            <tr><td>Marital Status:</td><td><%=agent.getMaritalStatus()%></td></tr>
            <tr><td>Created At:</td><td><%=agent.getCreatedAt()%></td></tr>
        </table>
        <%
            } else {
        %>
        <p>No field agent found.</p>
        <%
            }
        %>

        <p>
            Click <a href="menu.jsp">here</a> to go back to the menu or
            <a href="index.html">here</a> to go back to the main page.
        </p>
    </body>
</html>