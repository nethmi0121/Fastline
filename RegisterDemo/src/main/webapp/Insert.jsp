<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to top, rgba(0,0,0,0.5) 50%, rgba(0,0,0,0.5) 50%), url(1.jpg);
            background-size: cover;
            color: #000; /* Changed font color to black */
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 90vh;
        }

        h2 {
            margin-top: 80px; /* Adjusted margin to move the heading lower */
            padding: 20px;
            text-align: center;
        }

        table {
            width: 90%; /* Adjusted table width to fit within page margins */
            margin: 5px auto; /* Center the table */
            border-collapse: collapse;
            background: rgba(255, 255, 255, 0.9); /* Light background for table */
            border-radius: 10px;
            overflow: hidden;
        }

        td {
            padding: 15px;
            border: 1px solid #ff7200;
            text-align: left;
        }

        input[type="text"], input[type="email"], input[type="date"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ff7200;
            border-radius: 5px;
            background: transparent;
            color: #000; /* Changed input text color to black */
        }

        input[type="submit"] {
            background: #ff7200;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            color: #fff;
            cursor: pointer;
            transition: 0.3s ease;
            margin-top: 10px;
            display: block; /* Ensures the button is treated as a block-level element */
            margin-left: auto; /* Centers the button */
            margin-right: auto; /* Centers the button */
        }

        input[type="submit"]:hover {
            background: #fff;
            color: #ff7200;
        }

        .error-message {
            color: #ff0000; /* Red color for error messages */
            font-size: 14px;
            margin-top: 5px; /* Space between input and message */
        }
    </style>
    <script>
        function validateForm() {
            const nic = document.forms["registrationForm"]["nic"].value;
            const phoneNumber = document.forms["registrationForm"]["phoneNumber"].value;
            const username = document.forms["registrationForm"]["username"].value;
            const password = document.forms["registrationForm"]["password"].value;
            const confirmPassword = document.forms["registrationForm"]["confirm"].value;
            let valid = true; // Flag for form validity

            // Clear previous error messages
            document.getElementById("passwordError").innerText = "";

            // Validate NIC length
            if (nic.length > 12) {
                alert("NIC must be 12 characters or less.");
                valid = false;
            }

            // Validate phone number length
            if (phoneNumber.length !== 10) {
                alert("Phone number must be exactly 10 digits.");
                valid = false;
            }

            // Validate username length
            if (username.length > 15) {
                alert("Username must be less than 15 characters.");
                valid = false;
            }

            // Validate password match
            if (password !== confirmPassword) {
                document.getElementById("passwordError").innerText = "Passwords do not match.";
                valid = false;
            }

            return valid; // Return the overall validity
        }
    </script>
</head>
<body>

    <h2>Enter Your Details</h2>

    <form name="registrationForm" action="InsertServlet" method="post" onsubmit="return validateForm()">
        <table>
            <tr>
                <td>Name:</td>
                <td><input type="text" name="name" required></td>
            </tr>
            <tr>
                <td>NIC:</td>
                <td><input type="text" name="nic" maxlength="12" required></td> <!-- Limit NIC to 12 characters -->
            </tr>
            <tr>
                <td>DOB:</td>
                <td><input type="date" name="dob" required></td> <!-- Change input type to date -->
            </tr>
            <tr>
                <td>Email:</td>
                <td><input type="email" name="email" required></td>
            </tr>
            <tr>
                <td>Phone Number:</td>
                <td><input type="text" name="phoneNumber" maxlength="10" required></td> <!-- Limit phone number to 10 characters -->
            </tr>
            <tr>
                <td>User name:</td>
                <td><input type="text" name="username" maxlength="15" required></td> <!-- Limit username to 15 characters -->
            </tr>
            <tr>
                <td>Password:</td>
                <td><input type="text" name="password" required></td>
            </tr>
            <tr>
                <td>Confirm password:</td>
                <td>
                    <input type="text" name="confirm" required>
                    <div id="passwordError" class="error-message"></div> <!-- Error message for password matching -->
                </td>
            </tr>
            <tr>
                <td colspan="2"><input type="submit" value="Register"></td>
            </tr>
        </table>
    </form>

</body>
</html>
