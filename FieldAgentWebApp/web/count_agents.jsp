<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Count Field Agents Page</title>
    </head>
    <body>
        <h1>Count Field Agents</h1>

        <p>
            Please click the button below to display the total number of field agents.
        </p>

        <form action="ControllerServlet.do" method="POST">
            <table>
                <tr>
                    <td><input type="hidden" name="op" value="count"></td>
                    <td><input type="submit" value="COUNT"></td>
                </tr>
            </table>
        </form>
    </body>
</html>