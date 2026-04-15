<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Age Page</title>
    </head>
    <body>
        <h1>Edit Field Agent Age</h1>

        <p>
            Please enter the field agent ID and new age below.
        </p>

        <form action="ControllerServlet.do" method="POST">
            <table>
                <tr>
                    <td>Agent ID:</td>
                    <td><input type="text" name="agentId" required=""></td>
                </tr>
                <tr>
                    <td>New Age:</td>
                    <td><input type="text" name="age" required=""></td>
                </tr>
                <tr>
                    <td><input type="hidden" name="op" value="edit_age"></td>
                    <td><input type="submit" value="UPDATE AGE"></td>
                </tr>
            </table>
        </form>
    </body>
</html>