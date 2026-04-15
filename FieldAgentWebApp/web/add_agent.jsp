<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Field Agent Page</title>
    </head>
    <body>
        <h1>Register Field Agent</h1>

        <p>
            Please enter the field agent details below.
        </p>

        <form action="ControllerServlet.do" method="POST">
            <table>
                <tr>
                    <td>Agent ID:</td>
                    <td><input type="text" name="agentId" required=""></td>
                </tr>
                <tr>
                    <td>Name:</td>
                    <td><input type="text" name="name" required=""></td>
                </tr>
                <tr>
                    <td>Age:</td>
                    <td><input type="text" name="age" required=""></td>
                </tr>
                <tr>
                    <td>Gender:</td>
                    <td><input type="text" name="gender" required=""></td>
                </tr>
                <tr>
                    <td>Date of Birth:</td>
                    <td><input type="date" name="dob" required=""></td>
                </tr>
                <tr>
                    <td>Marital Status:</td>
                    <td><input type="text" name="maritalStatus" required=""></td>
                </tr>
                <tr>
                    <td>
                        <input type="hidden" name="op" value="add">
                    </td>
                    <td>
                        <input type="submit" value="REGISTER">
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>