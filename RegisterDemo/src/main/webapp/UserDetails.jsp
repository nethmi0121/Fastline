<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Details</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f0f0f0; /* Light grey background for the page */
            color: #333; /* Dark grey text for better contrast */
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        .navbar {
            width: 100%;
            height: 75px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #e0e0e0; /* Light grey background for navbar */
            position: fixed;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2); /* Subtle shadow */
        }

        .menu {
            display: flex;
        }

        ul {
            display: flex;
            justify-content: center;
            align-items: center;
            list-style: none;
            padding: 0;
        }

        ul li {
            margin: 0 20px;
        }

        ul li a {
            text-decoration: none;
            color: #333; /* Dark grey for links */
            font-weight: bold;
            transition: 0.4s ease-in-out;
        }

        ul li a:hover {
            color: #ff7200; /* Highlight color */
        }

        h2 {
            margin-top: 80px; /* Space for fixed navbar */
            padding: 10px;
            text-align: center;
            margin-bottom: 5px; /* Reduced space between heading and search bar */
            color: #ff7200; /* Heading color */
        }

        /* Search Input */
        #searchInput {
            margin: 10px auto; /* Reduced space between search bar and table */
            padding: 10px;
            width: 300px;
            border: 1px solid #ff7200;
            border-radius: 5px;
            background: rgba(255, 255, 255, 0.8); /* Light background */
            color: #333; /* Dark text */
        }

        /* Table styles */
        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            background: rgba(255, 255, 255, 0.9); /* Light background */
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1); /* Subtle shadow */
        }

        th, td {
            padding: 12px;
            border: 1px solid #ff7200; /* Border color */
            text-align: center;
        }

        th {
            background: #ffcc80; /* Light orange for headers */
            color: #333; /* Dark grey text */
        }

        button {
            background: #ff7200; /* Button color */
            border: none;
            padding: 8px 12px;
            border-radius: 5px;
            color: #fff;
            cursor: pointer;
            transition: 0.3s ease;
        }

        button:hover {
            background: #fff; /* Button hover background */
            color: #ff7200; /* Button hover text color */
        }

        /* Footer styles */
        .footer {
            width: 100%;
            background-color: #e0e0e0; /* Light grey footer */
            color: #333; /* Dark grey text */
            text-align: center;
            padding: 10px 0;
            position: relative;
            bottom: 0;
            margin-top: 20px; /* Adjusted for spacing */
            box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1); /* Subtle shadow */
        }

        .footer p {
            margin: 5px 0;
            font-size: 14px;
        }

        .footer a {
            color: #ff7200; /* Link color */
            text-decoration: none;
            margin: 0 10px;
            transition: 0.3s ease;
        }

        .footer a:hover {
            text-decoration: underline;
        }
    </style>
    <script type="text/javascript">
        function confirmDelete() {
            return confirm("Are you sure that you want to delete this account?");
        }
    </script>
</head>
<body>

    <div class="navbar">
        <div class="menu">
            <ul>
                <li><a href="#">HOME</a></li>
                <li><a href="#">ABOUT</a></li>
                <li><a href="#">SERVICE</a></li>
                <li><a href="#">TRAIN SCHEDULE</a></li>
                <li><a href="#">CONTACT</a></li>
            </ul>
        </div>
    </div>

    <h2>User Details Table</h2>

    <!-- Search Input -->
    <input type="text" id="searchInput" placeholder="Search..." oninput="filterTable()">

    <!-- Table Display -->
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>NIC</th>
            <th>DOB</th>
            <th>Email</th>
            <th>Phone Number</th>
            <th>Username</th>
            <th>Password</th>
            <th>Action</th>
        </tr>

        <!-- Loop through the users list -->
        <c:forEach var="users" items="${allUsers}">
        <tr>
            <td>${users.ID}</td>
            <td>${users.name}</td>
            <td>${users.nic}</td>
            <td>${users.dob}</td>
            <td>${users.email}</td>
            <td>${users.phoneNumber}</td>
            <td>${users.username}</td>
            <td>${users.password}</td>
            
            <td>
                <!-- Update Link -->
                <a href="Update.jsp?ID=${users.ID}&name=${users.name}&nic=${users.nic}&dob=${users.dob}&email=${users.email}&phoneNumber=${users.phoneNumber}&username=${users.username}&password=${users.password}">
                    <button>Update</button>
                </a>
                
                <!-- Delete Button with Confirmation -->
                <form action="DeleteServlet" method="post" onsubmit="return confirmDelete();" style="display:inline;">
                    <input type="hidden" name="ID" value="${users.ID}"/>
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
        </c:forEach>

    </table>

    <!-- JavaScript to Filter Table -->
    <script>
        function filterTable(){
            var input, filter, table, tr, td, i, j, txtValue;
            input = document.getElementById("searchInput");
            filter = input.value.toUpperCase();
            table = document.querySelector("table");
            tr = table.getElementsByTagName("tr");

            for (i = 1; i < tr.length; i++) { // Start from index 1 to skip header row
                tr[i].style.display = "none";  // Initially hide all rows
                td = tr[i].getElementsByTagName("td");

                for (j = 0; j < td.length; j++) {
                    if (td[j]) {
                        txtValue = td[j].textContent || td[j].innerText;
                        if (txtValue.toUpperCase().indexOf(filter) > -1) {
                            tr[i].style.display = ""; // Show row if a match is found
                            break;  // No need to check other cells in this row
                        }
                    }
                }
            }
        }

        // Add event listener to search input field
        document.getElementById("searchInput").addEventListener("input", filterTable);
    </script>

    <!-- Footer -->
    <footer class="footer">
        <p>&copy; 2024 FastLine. All rights reserved.</p>
        <p>
            <a href="#">Privacy Policy</a> | 
            <a href="#">Terms of Service</a>
        </p>
    </footer>

</body>
</html>
