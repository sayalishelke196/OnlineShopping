<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Home | Online Shopping</title>
<link rel="stylesheet" href=""> 
<style>
    /* Basic styling for presentation */
    .welcome-container {
        text-align: center;
        padding: 50px;
        border: 1px solid #ddd;
        border-radius: 8px;
        max-width: 600px;
        margin: 50px auto;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }
    h1 { color: #333; }
    p { font-size: 1.2em; color: #555; }
    .logout-btn {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 20px;
        background-color: #007bff;
        color: white;
        text-decoration: none;
        border-radius: 5px;
        transition: background-color 0.3s;
    }
    .logout-btn:hover {
        background-color: #0056b3;
    }
</style>
</head>
<body>

<%
    
    Integer userId = (Integer) session.getAttribute("userId");

    
    if (userId == null) {
        
        response.sendRedirect("login.jsp?error=access_denied");
        return; 
    }
%>

<div class="welcome-container">
    <h1>Login Successful!</h1>
    <p>Welcome to the Home Page, User ID: **<%= userId %>**.</p>
    <p>You now have access to protected content.</p>
    
    <a href="Logout.jsp" class="logout-btn">Logout</a>
</div>

</body>
</html>