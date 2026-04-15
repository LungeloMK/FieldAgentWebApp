<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get All Agents Page</title>
    </head>
    <body>
        <h1>Display All Field Agents</h1>

        <p>
            Please click the button below to display all field agents.
        </p>

        <form action="ControllerServlet.do" method="POST">
            <table>
                <tr>
                    <td><input type="hidden" name="op" value="get_all"></td>
                    <td><input type="submit" value="DISPLAY ALL"></td>
                </tr>
            </table>
        </form>
    </body>
</html>