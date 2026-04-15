<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Field Agent Page</title>
    </head>
    <body>
        <h1>Search Field Agent</h1>

        <p>
            Please enter the field agent ID below.
        </p>

        <form action="ControllerServlet.do" method="POST">
            <table>
                <tr>
                    <td>Agent ID:</td>
                    <td><input type="text" name="agentId" required=""></td>
                </tr>
                <tr>
                    <td>
                        <input type="hidden" name="op" value="search">
                    </td>
                    <td>
                        <input type="submit" value="SEARCH">
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>