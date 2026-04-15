<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.FieldAgent"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All Agents Outcome Page</title>
    </head>
    <body>
        <h1>All Field Agents</h1>

        <%
            List<FieldAgent> agents = (List<FieldAgent>) request.getAttribute("agents");
        %>

        <table border="1">
            <tr>
                <th>Agent ID</th>
                <th>Name</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Date of Birth</th>
                <th>Marital Status</th>
                <th>Created At</th>
            </tr>

            <%
                for (FieldAgent agent : agents) {
            %>
            <tr>
                <td><%=agent.getAgentId()%></td>
                <td><%=agent.getName()%></td>
                <td><%=agent.getAge()%></td>
                <td><%=agent.getGender()%></td>
                <td><%=agent.getDob()%></td>
                <td><%=agent.getMaritalStatus()%></td>
                <td><%=agent.getCreatedAt()%></td>
            </tr>
            <%
                }
            %>
        </table>

        <p>
            Click <a href="menu.jsp">here</a> to go back to the menu or
            <a href="index.html">here</a> to go back to the main page.
        </p>
    </body>
</html>