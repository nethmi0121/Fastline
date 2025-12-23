<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Update</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #e8e8e8; /* Light gray background */
            color: #000; /* Black font color */
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        h2 {
            margin-top: 50px; /* Increased margin to move title lower */
            margin-bottom: 20px; /* Space between heading and table */
            text-align: center;
            padding: 10px;
            color: #ff7200; /* Orange color for heading */
        }

        form {
            background: #f5f5f5; /* Light gray for the form */
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
            margin-top: 0; /* No extra space between heading and form */
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 0 auto;
        }

        td {
            padding: 15px;
            border: 1px solid #ff7200; /* Orange border for table cells */
            text-align: left;
        }

        input[type="text"], input[type="email"] {
            width: calc(100% - 20px);
            padding: 10px;
            border: 1px solid #ff7200; /* Orange border for inputs */
            border-radius: 5px;
            background: #ffffff; /* White background for inputs */
            color: #000; /* Black text color for inputs */
            font-size: 16px;
        }

        input[type="submit"] {
            background: #ff7200; /* Orange background for button */
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            color: #fff; /* White text color for button */
            cursor: pointer;
            transition: background 0.3s ease;
            margin-top: 10px;
            width: 100%;
            font-size: 16px;
        }

        input[type="submit"]:hover {
            background: #ffffff; /* White background on hover */
            color: #ff7200; /* Orange text color on hover */
        }
    </style>
</head>
<body>

<%
String ID = request.getParameter("ID");
String name = request.getParameter("name");
String nic = request.getParameter("nic");
String dob = request.getParameter("dob");
String email = request.getParameter("email");
String phoneNumber = request.getParameter("phoneNumber");
String username = request.getParameter("username");
String password = request.getParameter("password");
%>

<h2>Update Your Details</h2>

<form action="UpdateServlet" method="post">
    <table>
        <tr>
            <td>ID:</td>
            <td><input type="text" id="ID" name="ID" value="<%=ID%>" readonly></td>
        </tr>
        <tr>
            <td>Name:</td>
            <td><input type="text" id="name" name="name" value="<%=name%>" required></td>
        </tr>
        <tr>
            <td>NIC:</td>
            <td><input type="text" id="nic" name="nic" value="<%=nic%>" required></td>
        </tr>
        <tr>
            <td>DOB:</td>
            <td><input type="text" id="dob" name="dob" value="<%=dob%>" required></td>
        </tr>
        <tr>
            <td>Email:</td>
            <td><input type="email" id="email" name="email" value="<%=email%>" required></td>
        </tr>
        <tr>
            <td>Phone Number:</td>
            <td><input type="text" id="phoneNumber" name="phoneNumber" value="<%=phoneNumber%>" required></td>
        </tr>
        <tr>
            <td>User name:</td>
            <td><input type="text" id="username" name="username" value="<%=username%>" required></td>
        </tr>
        <tr>
            <td>Password:</td>
            <td><input type="text" id="password" name="password" value="<%=password%>" required></td>
        </tr>
        <tr>
            <td colspan="2"><input type="submit" value="Update"></td>
        </tr>
    </table>
</form>

</body>
</html> 
